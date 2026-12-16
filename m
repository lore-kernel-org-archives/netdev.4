Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401863;
	b=lyMVEjR7FSs/Nu2hUptSi4WeGTbStLpwaqoiCSoeAuBs10zooNHQZaq2kJOxOrzk1VtN
	 daz4UclCksJeKld0bGRGURJ1RmR6mQoAZVN/xObjv0BGUgx2NoLV6PaUoMzCspRWVcZiO
	 NJgjgxpzdF1cQhJcUQO+t8sw4+yUU3Q3rhUx1qMPNOrnT3+d/gTZmY82DXsrayh8op+1v
	 71/KZ5roK0RAMV3ANy+TvzQCy5CcMKvDPhuIFpIVYtRTi8KpPe4bhWAo5xeyxNBcEDnvZ
	 Ik0d9VGrAeUKBBGnnUDTFMfj8/6t4l9WbGnyxYu/HF4BLaNveD1e8JrbhkcFvJXLrGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EGyKFwIlrAXas17xocKLwhXqe8e5tb60IkjErlFgHnc=;
	b=YbyZcAck7IPNY4x4KHZXlan2kvIlHtP0WWlAoKOAjNCTIiHY3Pn00RFPUkFCBuTl9MaQ
	 5cYHUQn5YDRZKuHy2fUoPRaSD+Z+uxoeEj4RAv6SmGWYrZzjTpEfkDUoGR5MUWOw86rap
	 gMYabPY31Oi+dTlUWMESyHp7FMpNyrTi3RIcz5P9dk26MoetTexbvtr17jFtGP/k85wgH
	 cwl65S3vpw/rEW2sdmvlGTh6VIBgZSPSo5JIMTQhG493Wyq4Zc4EWXc6/1nMu4gN1s2rx
	 dQoA3psOQM6p1bYexz5ZTIiVdNBY41sL2+X6FwMRNvcdV0v6yTaTHqCEF8Jl0daYNOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iyPsGcef;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834A9606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 834A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iyPsGcef
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1463405a91.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401863; x=1798006663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGyKFwIlrAXas17xocKLwhXqe8e5tb60IkjErlFgHnc=;
        b=iyPsGcefzY2oLOhDglXykXV03EdXKA8kJJdIsMLX2ktvQu0+kOqMJZtinbAGowX+Ry
         Ip+zeFcRB6EH5DQOfGXCjayh6PDni3b/AOZNQIXToRCSU/nfLX70X22ZmFQKvStCjmEL
         4ZBAznS6L8zH5QHQCDuVjjbhqMlL1ZdB9Q/2fsNWAyxJAA5FSyErQfy2xk7BuXFOHxc2
         KUFb0KMxpRtpprV6P/HTsqreUNVvMIif0ZcREUgo9yDaI7IQ7hPX8g15MZaG6GzJX4dO
         H33fbkJuEmZBEVRLnomz1EXshcX19om2eT4LLquaq5PURd9ehFTjlIvTb5sGOhMoPdQ9
         5ISQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401863; x=1798006663;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGyKFwIlrAXas17xocKLwhXqe8e5tb60IkjErlFgHnc=;
        b=dRAbjzvRdLQTcixZ4VTnCttB+/89XkOv8qBxxFaFRXMdsi8NKFM0ivk7XHvN9qcuJC
         7HojX/1Z2M1rK533IZlZLZGOBTcHmQekQjyoFcWY1OsomRqzHnn/viYmaBIFa6QnzaEk
         d8PIAxIehk+0j2mZiFCo+zn208S7Pdb66i1BO9qFWM+o2gXOn6xDF+KJ6xz4h++SjIxC
         tz1xrQlGOE823/hbbqXy7DlAOYg3TTA9ZK6tHsV5IDod0f9RfF+HJWg0PP+PmAd4JSg6
         8noCwcf54kENRTApywfsdIhKonGiMUL4/t3QWIQp8dzZuCC+RCVWOYADydv0rrVgD4Hi
         zqmw==
X-Gm-Message-State: AB4q+uGZhuo9hEEZPvbLMQXJkQu4HdoJZD9RL4GLK20Nh48sd8c7FKNj
	mpG6CHnlDv1nz2oDBXccVb7RWpKaZtt6f3YwyyQQhxLd2v9DiFQwmVA8rPt7yyLRicCVWs1l7sa
	yWXr/yoc=
X-Gm-Gg: AZFdTZfwp/5OHULWBA2BeRSGCQTcElhTRnBIWgO9IF3J3dwQ4+ZyahGl65NaUBXGnaw
	FmSKe75IiPwATAYD2j9SY0F86yJ0dOwsJv17dGD8Hp5cvggDXXWKebkdmA/v71j/0qXFxOUGuzw
	Oiv5zoHA82FQEgHBuiNtDdJW2ji5ACsO8J5lOUBYc9bTOFi5e945WJdI7jX2zT3gdtew4ksAHsJ
	V+DZRw0pCahWf61HGT58JiSfg/2K58NXaOqpdPO8pNGOQnFIfffRx0ZiOdfH98dE0g+pJYEcWDS
	FWwBznhjklNNsipFf7XUI0lK95dHvu72K7itEOmbX9Z9y12vcChh/3FHYe9D2E3yundqQOVEkqD
	C9Ag8fr5Q2GnVdpuVNPCUiFpOPSe/yHzVO7Z9P6qPFFHoitac2VgXlXhgJg7eG51MU00dtcPKwf
	4H2Sz2aGT2MWWzWS5soyYEJDWDi91RXV0lGbvy/PCs+SpEr989Oo9T2lFAglAMjfC8x2wTfwu1U
	YuBju/DbDI6vqX08/2q7oGcNXpTDmGdWFijpFRlTv32yhF2SPiklXa7uqcw2LFHqfTMqY6ZKauC
	AvBE3mUrsWy2knx44F0AhiXPvcKcRzJd6xhap38jInie8StN9SD2dImk4ELsSvOTS7f1XdD+bl5
	InCV7feCeQglzIZEo
X-Received: by 2002:a17:90b:5347:b0:3b5:7d1d:8842 with SMTP id 98e67ed59e1d1-3b94c9f9a0dmr975308a91.40.1797401862796;
        Tue, 15 Dec 2026 22:17:42 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm7901272a91.13.2026.12.15.22.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:17:42 -0800 (PST)
Date: Tue, 15 Dec 2026 22:17:39 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: z.szczesny@ziggi.pl
Cc: netdev@vger.kernel.org
Subject: Re: [RFC] net: centralized network port allocation and ownership
 management
Message-ID: <20261215221739.6a1eeb66@phoenix.local>
In-Reply-To: <3a984d65fa64265a7122d3f0bc683fd8@ziggi.pl>
References: <3a984d65fa64265a7122d3f0bc683fd8@ziggi.pl>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 18:46:01 +0100
z.szczesny@ziggi.pl wrote:

> Hello,
> 
> I would like to propose an architectural extension to the Linux 
> networking subsystem: a centralized Network Port Manager (NPM).
> 
> The motivation is a relatively simple observation: Linux already manages 
> network port allocation internally, but it does not provide a unified 
> mechanism for managing port ownership, application-level allocation 
> policies, and authorization.
> 
> Applications can independently request specific ports or rely on 
> automatic ephemeral port allocation. The kernel prevents allocation 
> conflicts, but administrators have no single authoritative interface for 
> managing these allocations, identifying their owners, and controlling 
> which applications are allowed to use them.
> 
> I believe this could be addressed by extending the existing kernel 
> allocation infrastructure rather than introducing a separate networking 
> stack.

I understand kind of what you want but the problem is way more complex
than your proposal and you can do most of it already.

The AI response was:

This is a list of features without a problem statement. What concrete
policy are you unable to express today? Almost everything here already
exists.

Bind/connect policy per application:
  cgroup BPF bind4/bind6/connect4/connect6/post_bind hooks.
  systemd SocketBindAllow=/SocketBindDeny= is built on these.

Mandatory enforcement:
  LSM socket_bind/socket_connect hooks, SELinux port labels
  (name_bind, name_connect), Landlock TCP bind/connect rules, BPF LSM.

Registry:
  The bind hash tables are the registry. inet_diag dumps them with
  uid, cgroup id and socket cookie; ss -p adds the process.

Reservations:
  ip_local_reserved_ports, ip_unprivileged_port_start,
  CAP_NET_BIND_SERVICE, socket activation.

You list most of these in section 6 and then say they are not unified,
without naming anything they cannot do.

The model also has problems:

 - A socket does not have an owning process. File descriptors are
   inherited across fork and passed over SCM_RIGHTS, so the process
   identity recorded at allocation is stale immediately. The kernel
   has no concept of "application" beyond uid, cgroup and LSM label.

 - Ephemeral ports are not exclusive resources. Uniqueness on connect
   is the 4-tuple; one local port legitimately carries many
   connections. A per-allocation record with timestamp and status
   duplicates struct sock and puts new work in the connect hot path.

 - Port conflicts between applications are already solved by network
   namespaces.

 - Ports are also chosen without a socket bind: NAT port selection in
   conntrack, kernel sockets (vxlan, wireguard, NFS). And TCP plus UDP
   is not all of it: SCTP, MPTCP subflows, raw and packet sockets.

A new in-kernel policy engine with a netlink daemon is not going to be
accepted when the same policy can be done with BPF. If what is missing
is a single admin tool that presents and configures all of this, that
is a userspace project and needs no kernel changes.

If there is a specific allocation path that the existing hooks do not
see, send a patch for that hook.
