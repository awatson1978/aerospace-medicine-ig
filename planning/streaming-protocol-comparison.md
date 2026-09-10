# Streaming and Event-Delivery Options for Spaceflight Medical Data

Status: draft v0.1, 2026-09-10. Slide material to accompany
`norm-dtn-fhir-transport-plan.md`.

Two tables follow. Table 1 is sized for one slide (drop rows 7 to 11 if space is
tight). Table 2 is the reference version with the facts behind each cell and
sources. Speaker notes are at the end.

Ratings used in both tables:

- Disruption tolerance: how long the link can be down without data loss.
  None = connection must stay up; Low = auto-reconnect, seconds; Medium = a
  broker or server queues for an offline client, minutes to hours, single hop;
  High = multi-hop store-and-forward, hours to weeks.
- Delay tolerance: the longest one-way delay the protocol's own timers cope with.
  LEO (< 1 s), Lunar (1.3 s one way), Mars (3 to 22 min one way).

## Table 1. Slide version

| Option | What it is | Pattern | Reliability | Disruption / delay tolerance | Fan-out | FHIR-aware | Best fit in a mission |
|---|---|---|---|---|---|---|---|
| **MQTT** (OASIS 5.0) | Lightweight pub/sub messaging over TCP via a broker | Publish/subscribe on topics | QoS 0/1/2; persistent sessions queue at broker | Medium / LEO | Yes (topics) | No (payload-agnostic) | Device and telemetry bus inside a vehicle or habitat |
| **DTN Bundle Protocol v7** (RFC 9171) | Store-carry-forward overlay network for disrupted links | Unicast bundles; multicast experimental | Hop-by-hop via LTP/TCPCL; no end-to-end ack in v7 | High / Mars | Limited (imc: on ION) | No | The network layer for anything crossing a space link |
| **NORM** (RFC 5740) | NACK-based reliable multicast with FEC over UDP | One-to-many object and stream delivery | Selective NACK repair + FEC; optional positive ACK | Low / Lunar (GRTT ceiling 1000 s) | Yes (native multicast) | No | One-to-many bulk and stream distribution; group FEC delivery |
| **FHIRcast** (HL7 v3.0) | Context synchronization between clinical apps via a Hub | Hub-and-subscriber over WebSocket (WebSub model) | Hub delivers events; no durable queue | None / LEO | Yes (all subscribers of a session) | Yes (events carry FHIR resources) | Keeping crew and ground consoles on the same patient, study or report |
| **FHIR R5 Subscriptions** (topic-based; R4 backport) | Server-side change notification: SubscriptionTopic + Subscription | Pub/sub with rest-hook, websocket, email or message channels | Notification bundles with status, heartbeat, `$events` replay | Medium (server retries, replay) / Lunar via message channel | Yes | Yes (native) | Telling onboard apps and the ground what changed in the crew FHIR server |
| **WebSockets** (RFC 6455) | Full-duplex framed channel over one TCP connection | Point-to-point stream | TCP only; no resume in spec | None / LEO | No (app-level) | Carrier only (FHIRcast, Subscription websocket channel) | Live UI feeds inside one connected segment |
| FHIR Messaging (Bundle `message`) | Transport-agnostic event bundles with MessageHeader | Point-to-point or routed via intermediaries | Reliable-messaging dedupe on Bundle.id / MessageHeader.id; response codes | Inherits carrier (High over DTN) / Mars | Via carrier | Yes (native) | Store-and-forward consults, orders and results across the space link |
| Server-Sent Events (HTML spec) | One-way HTTP event stream | Server push to client | Auto-reconnect with Last-Event-ID | Low / LEO | No | No | Dashboards and status feeds on the ground |
| Kafka / AMQP 1.0 brokers | Durable logs (Kafka) or queues (AMQP) | Pub/sub with consumer groups and replay | At-least-once, replayable | Medium to High (single site) / LEO | Yes | No | Ground segment archive, fan-out to consoles and LSAH |
| CFDP (CCSDS 727) and LTP (RFC 5326) | Space file delivery and long-delay link reliability under BP | Point-to-point | Class 1 or 2; LTP red/green parts | High (with BP) / Mars | No | No | Large imaging files and the reliable link under bundles |
| DDS (OMG) | Data-centric real-time pub/sub with QoS policies | Topic pub/sub, multicast-capable | Reliable or best-effort per topic, durability QoS | Low / LEO | Yes | No | Onboard real-time bus between medical devices and flight software |
| **Proposed stack: FHIR over NORM over DTN** | This plan | Group delivery of FHIR objects over the mission DTN | NORM repair + FEC, BP storage, application receipts | High / Mars (broadcast profile) | Yes | Yes | Crew-to-ground and ground-to-fleet medical record exchange in every regime |

## Table 2. Reference version

### MQTT

- Standard: OASIS MQTT 5.0 (2019); 3.1.1 (2014) still common. MQTT-SN variant
  for UDP and sensor networks (QoS -1, 0, 1 only; no QoS 2).
- Layer and pattern: application-level publish/subscribe through a broker over
  TCP (or over WebSockets). 2-byte fixed header; topic hierarchy with wildcards.
- Reliability: QoS 0 (at most once), 1 (at least once), 2 (exactly once between
  client and broker). Persistent sessions keep subscriptions and queued QoS 1/2
  messages for an offline client; MQTT 5 splits this into Clean Start plus a
  Session Expiry Interval. Retained messages keep the last value per topic for
  late joiners.
- Disruption and delay: the client must reach the broker; keepalive is
  seconds. Queuing at the broker covers a client outage of minutes to hours, but
  there is no multi-hop store-and-forward and no notion of a link that is down
  for days. Fine at LEO delay; usable at lunar delay with long keepalives;
  not designed for Mars.
- Fan-out: yes, every subscriber of a topic.
- FHIR: none; carries any payload. Sparkplug B adds a device data model.
- Security: TLS plus username/password or client certificates; MQTT 5 enhanced
  authentication.
- Mission fit: the onboard telemetry and device bus (vital signs, environmental
  sensors); a broker on each vehicle, bridged across the space link by something
  else.
- Sources: https://docs.aws.amazon.com/iot/latest/developerguide/mqtt.html ;
  https://www.emqx.com/en/blog/mqtt-session ;
  https://www.hivemq.com/blog/mqtt-essentials-part-7-persistent-session-queuing-messages/

### DTN Bundle Protocol version 7

- Standard: RFC 9171 (2022); security RFC 9172/9173; TCPCLv4 RFC 9174; ipn
  scheme update RFC 9758 (2025); CCSDS BPv7 profile in review (734.2-P-1.1).
- Layer and pattern: overlay network layer. Bundles are stored at each node and
  forwarded when a contact exists (scheduled via contact graph routing / SABR).
- Reliability: hop-by-hop from the convergence layer (LTP red parts, TCPCL
  acks). BPv7 removed custody transfer; the bundle-in-bundle replacement draft
  expired in 2025. Status reports are optional and unreliable. End-to-end
  assurance is the application's job (ION's DTPC is the reference pattern).
- Disruption and delay: designed for both. Lifetimes of hours to weeks; timers
  derive from lifetime, not round-trip time.
- Fan-out: unicast endpoints; `imc:` multicast exists in ION only; no reliable
  multicast standard.
- FHIR: none; carries any application data unit.
- Security: BPSec integrity and confidentiality blocks; COSE context at IETF
  consensus stage (2026).
- Maturity: operational NASA service in the Near Space and Deep Space Networks
  since January 2026; ION on ISS since 2016; HDTN flew BPv7 with BPSec in 2024;
  LunaNet requires it.
- Mission fit: the mission network. Every option above the line must ride on it
  to cross a space link.
- Sources: https://datatracker.ietf.org/doc/rfc9171/ ;
  https://www.nasa.gov/communicating-with-missions/delay-disruption-tolerant-networking/ ;
  https://ntrs.nasa.gov/api/citations/20240007078/downloads/HDTN_ISS_Testing_2024.pdf

### NORM

- Standard: RFC 5740 with building blocks RFC 5401 (2009); NRL reference
  library 1.5.x (C++, bindings for Python, Java, .NET, Rust).
- Layer and pattern: transport over UDP. Sender streams objects (data, file,
  stream) to a multicast group or a unicast peer; receivers NACK for missing
  content with random back-off and suppression; Reed-Solomon parity repairs
  erasures, reactively or proactively.
- Reliability: selective NACK repair; optional positive ACK from named receivers
  (watermarks); silent-receiver mode with proactive FEC for one-way links.
- Disruption and delay: timers scale from the advertised group RTT, which is
  quantized with a 1000 s ceiling and defaults to a 10 s maximum. Receivers drop
  a quiet sender after about 200 s at default robust factors (configurable to
  infinite). Comfortable at LEO and lunar delay; Mars delay exceeds the wire
  format, so NORM there is a FEC broadcast, not a repair protocol.
- Fan-out: native; NACK suppression keeps feedback bounded for large groups.
- FHIR: none.
- Security: none in the protocol; rely on the layer below (BPSec) or the payload.
- Maturity: used for ISS telemetry distribution on ground networks; DTN2 had a
  NORM convergence layer; ZeroMQ has a `norm://` transport.
- Mission fit: one-to-many distribution of medical record updates, protocol
  updates and telemetry to several consoles; group delivery over the DTN via the
  adapter in the companion plan.
- Sources: https://www.rfc-editor.org/rfc/rfc5740.html ;
  https://github.com/USNavalResearchLaboratory/norm ;
  https://ntrs.nasa.gov/citations/20180005140

### FHIRcast

- Standard: HL7 FHIRcast v3.0.0 (STU3). STU1 and STU2 allowed webhook
  callbacks; STU3 removed webhooks in favor of WebSockets as the single channel.
  Modeled on the W3C WebSub pattern.
- Layer and pattern: application-level context synchronization. A Hub keeps a
  session (topic); subscribers get events such as `Patient-open`,
  `Patient-close`, `DiagnosticReport-open`, `DiagnosticReport-update` (content
  sharing). On subscription the Hub replays the most recent open event per anchor
  type so a new subscriber lands in the current context.
- Reliability: the Hub delivers over the WebSocket; there is no durable queue or
  replay beyond the current-context resend. A subscriber that disconnects
  resubscribes and receives the current context, not the history.
- Disruption and delay: assumes a live connection; LEO only. At lunar delay the
  interaction works but feels slow; at Mars delay context sync is meaningless.
- Fan-out: all subscribers of a session.
- FHIR: native; event payloads carry FHIR resources and references.
- Security: OAuth 2.0 / SMART scopes.
- Mission fit: keeping the crew medical officer's workstation and the flight
  surgeon's console on the same patient, image or report during a real-time
  telemedicine session in LEO or cislunar space. Not a data transfer mechanism.
- Sources: https://fhircast.hl7.org/ ; https://fhircast.hl7.org/2-4-Subscribing.html ;
  https://build.fhir.org/ig/HL7/fhircast-docs/6_change-log.html

### FHIR R5 Subscriptions (topic-based)

- Standard: FHIR R5 core (`SubscriptionTopic`, `Subscription`,
  `SubscriptionStatus`); Subscriptions R5 Backport IG for R4 and R4B (v1.1
  published, v1.2 in ballot), which is what this IG's FHIR 4.0.1 base would use.
- Layer and pattern: server-side pub/sub. A topic defines resource or event
  triggers; a subscription picks a channel: `rest-hook` (HTTP POST to an
  endpoint), `websocket` (no client endpoint needed), `email`, or `message`
  (notifications wrapped as FHIR message bundles sent to a FHIR server).
  Additional channel types can be defined externally (`backport-channel-type`).
- Reliability: three notification types (handshake, event, heartbeat), each a
  `subscription-notification` Bundle with a `SubscriptionStatus`; content
  `empty`, `id-only` or `full-resource`; `$status` reports state and `$events`
  replays events by number, so a client can recover after an outage. Delivery
  attempts and retry policy are server-specific.
- Disruption and delay: the server tolerates a client outage (retries, replay);
  no multi-hop storage. Over DTN, the `message` channel is the natural bridge:
  notification bundles become FHIR messages carried by whatever crosses the
  link. Native channels are LEO/lunar; the message channel inherits the carrier.
- Fan-out: as many subscriptions per topic as needed.
- FHIR: native.
- Security: SMART on FHIR / OAuth 2.0 on the REST side.
- Mission fit: change notification out of the crew FHIR server to onboard
  decision support and, via the message channel and the proposed transport, to
  the ground.
- Sources: https://hl7.org/FHIR/R5/subscriptions.html ;
  https://build.fhir.org/ig/HL7/fhir-subscription-backport-ig/channels.html ;
  https://build.fhir.org/ig/HL7/fhir-subscription-backport-ig/notifications.html

### WebSockets

- Standard: RFC 6455 (2011); browser API; secure variant `wss://` over TLS.
- Layer and pattern: full-duplex, message-framed channel over a single TCP
  connection, point to point. No topics, no persistence, no resume; a connection
  dies on network change (WebTransport over QUIC fixes that with connection ids
  but is not production-grade in 2026).
- Reliability: TCP in-order delivery while connected; anything else is the
  application's job.
- Disruption and delay: none; reconnect logic and replay must be built on top.
  LEO only in practice.
- Fan-out: application-level (a server writes to many sockets).
- FHIR: carrier for FHIRcast and for the Subscription `websocket` channel.
- Mission fit: live feeds to user interfaces within one connected segment
  (habitat LAN, ground control room).
- Sources: https://websocket.org/comparisons/ ;
  https://rxdb.info/articles/websockets-sse-polling-webrtc-webtransport.html

### Others worth a mention

- FHIR Messaging (Bundle type `message`): transport-agnostic by design ("file
  transfer, HTTP, MLLP, MQ series messaging or anything else"); reliable
  messaging requires dedupe on `Bundle.id` and `MessageHeader.id` and responses
  quote the request id with `ok`, `transient-error`, `fatal-error`. This is the
  FHIR unit that the proposed transport carries. Source:
  https://www.hl7.org/fhir/R4/messaging.html
- Server-Sent Events: one-way HTTP stream with built-in reconnect and
  `Last-Event-ID`; simplest choice for ground dashboards.
- Kafka and AMQP 1.0: durable, replayable pub/sub for the ground segment
  (archive feeds, fan-out to consoles and the Lifetime Surveillance of Astronaut
  Health database); too heavy and too chatty for flight links.
- CFDP (CCSDS 727.0-B) and LTP (RFC 5326): the space-standard file delivery and
  link reliability protocols; CFDP over BP (ION, TReK) is how large payload files
  move today; both are point to point and unaware of application content.
- ION Bundle Streaming Service (BSS/BSSP): streaming over DTN with a real-time
  best-effort channel plus a reliable channel for later gap-free playback; flown
  on KPLO from lunar orbit. Closest existing analogue to a NORM stream over BP.
- DDS (OMG Data Distribution Service): data-centric pub/sub with per-topic QoS
  (reliability, durability, deadline, liveliness), multicast-capable, used in
  ROS 2 and flight software; a strong onboard bus but not a space-link protocol.
- gRPC streaming (HTTP/2, protobuf): bidirectional service-to-service streams;
  good onboard between services, no disruption tolerance beyond TCP.
- HL7 v2 over MLLP: the legacy device and lab integration transport (IHE PCD
  DEC uses it); point to point with acknowledgments; ground-side only.

## Speaker notes

1. These are layers, not competitors. FHIRcast and FHIR Subscriptions define
   what to send and when. WebSockets, MQTT, SSE and DDS carry it inside a
   connected segment. NORM adds group reliability and FEC. The Bundle Protocol is
   the only thing on the list that crosses a space link on its own.
2. The dividing line is the space link. Everything that assumes a live TCP
   connection (WebSockets, FHIRcast, MQTT, SSE, gRPC) stops at the vehicle or
   the ground station. NASA's operational answer for crossing the link is DTN,
   and LunaNet mandates it.
3. FHIR already has the right units. Message bundles are transport-agnostic and
   carry their own dedupe keys; history bundles are the spec's replication
   primitive; Subscriptions can emit notifications as messages. None of that
   changes when the carrier is a bundle instead of an HTTP POST.
4. NORM fills the one-to-many gap. BP has no standard reliable multicast and no
   FEC; NORM has both, with a silent-receiver mode for one-way links. Its
   timers cap at a 1000 s round trip, so at Mars it runs as a FEC broadcast and
   the application layer closes the loop with receipts.
5. Recommended mapping: MQTT or DDS on the vehicle bus; FHIR Subscriptions and
   FHIRcast for onboard and LEO real-time workflow; FHIR Messaging over NORM
   over BP for anything that leaves the vehicle; Kafka or AMQP on the ground
   behind the DTN gateway.
