Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.204.218.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356764;
	b=K0dhbeLWyZLnJWbSeUw1ywD+PQvCs/m9bTid91gCWIUjtiu+bVQ9RzdyQeixGXCsawld
	 9ySUaVerIbzoEB7LNecO7FajtttLFzGYHKr30CRPiIYhq7GpL5YbuAfc6h4TfaT7d+Uy9
	 d8xKJ5uFuRfpKHAxqrsZKCaRpGnasyuGM3gy3iBmu8OcjsQzpAEXGVBN4V4l2CFMWzb8f
	 D0SSikH6mDi84QM31Y3lPd6W+3WZW4w3EokeG1thvzt183i+z/CStgK5z/zTPLzdEYu30
	 mkEIg9xk+1U0VcZz3AKXwN1Gz9B8wgxBDTPs019LTUf8K9MaqHv+zAY+vBtUaFuUvSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356764;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:
	 Subject:Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=oQWnEuzTh8HxXVUKxQMcLb9082l1qyLiMuNiY14pvAo=;
	b=TGqfbe971EpT2PtGj28W+suD50+JduL8SisOh228C9fc4dP3Z7wl8Z4Q2wqTCdjGoMqt
	 XDxmin06Bw95pahz55FIawFjYdSLLJHPkxUj5Ql7SnW6VOwgOiZzjRDpQeI0YuiS8T8W9
	 ltM0f9ocCqeC6nzW9IWk/M48YksHQCZnz2OAoVvX5vb0N4sFFtnrZZywe6pLTG523aYQs
	 6ED+7r1hINjnNy+MLSZ9UViLuMDv4YzXyRYe8SUyp6al/BuyxVVreAyAUTudubNB//ger
	 kThKQpnV/rNNqSkJpp2bvPJYQlacYff4xjvg9zHxx7eDAM0bpgPIbyhyECVftzwFSLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ziggi.pl;
	spf=pass smtp.mailfrom=ziggi.pl;
	dkim=fail reason="signature verification failed" header.d=ziggi.pl header.i=@ziggi.pl header.a=rsa-sha256 header.s=x header.b=Em87XobG;
	arc=none smtp.remote-ip=185.204.218.169
Received: from s152b.cyber-folks.pl (s152b.cyber-folks.pl [185.204.218.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349DA606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 349DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ziggi.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziggi.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ziggi.pl header.i=@ziggi.pl header.a=rsa-sha256 header.s=x header.b=Em87XobG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=ziggi.pl;
	s=x; h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:To:From:Date
	:MIME-Version:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=oQWnEuzTh8HxXVUKxQMcLb9082l1qyLiMuNiY14pvAo=; b=Em87XobGzIvHqS0Kfg9113vMMw
	F9V15jG7knRfJBLhjjBAIR/ui9yQdzOTr2uWnowma2S7QVFUT4QaNqOI7esZma5qq6Cjt0QsrEZpj
	GP1UEaojzNHW7Q9XKdXb4WTECQOGdjTLx2Xr8110wQleTcOzxCTLFqjorWdCkRrFUd4TISozxWGdZ
	gHaUQkb84X+jKUiQeABltR+VqbMCx4bsqIWQdr2jxHgOXQEIYsRiGloRqEEvQuj/EooS2HDvn1uMv
	OLB6zZhmeSpZMqMHTKaytHGevAQ/NfCp1qo378mp/GO/06XeGrGNBNlCGNwJiR1Nr58ee4eqdOSpt
	aTSgUrug==;
Received: from [193.218.153.3] (helo=localhost)
	by s152.cyber-folks.pl with esmtpa (Exim 4.100.3)
	(envelope-from <z.szczesny@ziggi.pl>)
	id 1xdWbB-00000000IYo-2Pj1
	for netdev@vger.kernel.org;
	Tue, 15 Dec 2026 18:46:01 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 18:46:01 +0100
From: z.szczesny@ziggi.pl
To: netdev@vger.kernel.org
Subject: [RFC] net: centralized network port allocation and ownership
 management
Message-ID: <3a984d65fa64265a7122d3f0bc683fd8@ziggi.pl>
X-Sender: z.szczesny@ziggi.pl
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: z.szczesny@ziggi.pl

Hello,

I would like to propose an architectural extension to the Linux 
networking subsystem: a centralized Network Port Manager (NPM).

The motivation is a relatively simple observation: Linux already manages 
network port allocation internally, but it does not provide a unified 
mechanism for managing port ownership, application-level allocation 
policies, and authorization.

Applications can independently request specific ports or rely on 
automatic ephemeral port allocation. The kernel prevents allocation 
conflicts, but administrators have no single authoritative interface for 
managing these allocations, identifying their owners, and controlling 
which applications are allowed to use them.

I believe this could be addressed by extending the existing kernel 
allocation infrastructure rather than introducing a separate networking 
stack.

1) ‎Proposed functionality

The proposed Network Port Manager would provide:

A centralized registry of local network port allocations.
Identification of the process and application requesting each 
allocation.
Authorization of explicit port allocation requests.
Automatic allocation of available ports when an application requests an 
arbitrary port.
Registration of dynamically allocated ephemeral source ports.
Application-specific port reservations.
Prevention of unauthorized direct port allocation.
A unified administrative interface for inspecting and managing 
allocations.
The fundamental requirement is that applications should not 
independently acquire local network ports without going through a common 
allocation and authorization mechanism.

2) Allocation model

The manager should support three allocation scenarios.

A. Explicit allocation
An application requests a specific port, for example TCP/8080.
The manager checks availability and authorization, reserves the port 
atomically, records the allocation and allows the application to 
proceed.

B. Dynamic allocation
An application requests any available port.
The manager selects an available port from the configured allocation 
range, reserves it and returns the resulting socket to the application 
through the existing socket API.

C. Implicit allocation
An application establishes an outgoing connection without explicitly 
binding a local port.
The kernel automatically selects an ephemeral source port. This 
operation should also be integrated into the centralized allocation and 
registration mechanism.

The same principle should apply to UDP sockets acquiring local ports 
implicitly.

3) Ownership and registration

Each allocation should be associated with structured ownership 
information, including:

Network namespace.
Transport protocol.
Address family.
Local IP address.
Local port.
Process identity.
User identity.
Application or cgroup identity.
Allocation type (explicit, dynamic or implicit).
Allocation timestamp.
Current status.
Optional administrative description.

The registry should distinguish persistent reservations from actual 
socket allocations.
It should also support multiple authorized owners where existing socket 
sharing mechanisms permit this.

4) Kernel enforcement

This is the most important part of the proposal.
A userspace monitoring utility would not be sufficient.
The kernel must provide an enforcement mechanism ensuring that 
applications cannot bypass the manager by directly invoking existing 
socket allocation operations.
This should cover:

bind() with an explicitly specified port.
bind() with port zero.
Automatic source-port allocation during connect().
Implicit UDP port allocation.
IPv4 and IPv6.
TCP and UDP.

The existing socket API should remain available to applications. 
Ideally, existing applications would require no modifications.

The kernel should remain the authoritative source of allocation state 
and perform allocation, conflict detection and reservation atomically.

5) Proposed architecture

A possible implementation would consist of two cooperating components.
Kernel component:

Integration with existing port allocation algorithms.
Allocation and ownership registry.
Authorization and policy enforcement.
Atomic reservation and release.
Event reporting.
Userspace management daemon:
Persistent allocation policies.
Application-specific reservations.
Administrative configuration.
Monitoring and reporting.
Ownership metadata.

The daemon should communicate with the kernel through an appropriate 
Netlink interface or an extension of an existing interface.

Importantly, normal allocation operations should not require synchronous 
communication with userspace. The kernel should enforce previously 
registered policies directly.

If the daemon terminates, existing allocations should remain valid and 
the kernel should retain the last registered policy state.

6) Relationship to existing Linux mechanisms

I am aware that Linux already provides several relevant mechanisms:
bind() and automatic ephemeral port allocation.
ip_local_port_range and ip_local_reserved_ports.
sock_diag and inet_diag.
cgroup BPF socket address hooks.
LSM security hooks.
systemd socket activation.

These mechanisms provide important parts of the required functionality.
However, they do not provide a unified allocation authority combining 
mandatory authorization, application ownership registration, dynamic 
allocation and administrative management.

The proposal is not intended to replace existing port allocation 
algorithms, but to extend them with this missing management layer.

7) Allocation scope and compatibility

The implementation should account for the fact that port uniqueness is 
determined by more than the numerical port value.
Relevant dimensions include:
Network namespaces.
TCP versus UDP.
IPv4 versus IPv6.
Local addresses.
Existing socket sharing semantics.
SO_REUSEADDR and SO_REUSEPORT.
Device and routing-domain bindings where applicable.

The mechanism should also distinguish listening sockets from outgoing 
connections and their automatically allocated local source ports.

A gradual implementation would be preferable, initially providing 
ownership registration and policy-based authorization, followed by 
complete enforcement of all relevant allocation paths.

8) Questions for discussion

I would particularly appreciate feedback on the following points:
Would it be reasonable to extend the existing Linux port allocation 
infrastructure with a centralized ownership and authorization layer?

Which existing kernel structures and allocation paths would be the most 
appropriate integration points?
Could the existing allocation algorithms be extended to register 
ownership information atomically, without introducing significant 
performance overhead?

Would a kernel-maintained registry combined with a privileged userspace 
policy daemon be an appropriate architecture?
What would be the most effective way to enforce mandatory authorization 
across both explicit and implicit port allocation paths?

Could this functionality be introduced incrementally while preserving 
the existing socket API and compatibility with legacy applications?

9) Expected benefits

Such a mechanism would provide:

A single authoritative view of local network port allocations.
Reliable identification of the applications using individual ports.
Prevention of unauthorized port occupation.
Consistent allocation of both explicitly requested and dynamically 
selected ports.
Application-specific reservations and policies.
Simplified system administration and network diagnostics.
Better security auditing and resource accountability.

The central idea is to treat local network ports as explicitly managed 
system resources rather than allowing applications to acquire them 
independently of a unified management policy.

I am submitting this as an initial architectural RFC, not as a patch. I 
would welcome criticism of the concept, suggestions for an appropriate 
kernel integration strategy, and an assessment of whether this 
functionality would be a useful addition to Linux.

Thank you for your time.
Best regards
Zbigniew P. Szczesny
z.szczesny@ziggi.pl
