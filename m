Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037506;
	b=b7oru86HxbWDAMpB315qGarvjFV2d/Aq8hxb/mR7eLc2RS/W2lEG78ZOtvD07Kv5pMnR
	 7Qu0Tbpk1ifA4M8FxoGf3UZUKk7UUwRhP5eAB0v0A/Mc2DceoAmBjyRtnLZsOjAh43joL
	 O79XmB6VTdchdxlc2QI+ssl65YYOzEZG4GFJUw0gqrsx7ZPRWJbLtgOp7MzK80CZBik75
	 u/20IvNcmF0/YG7ZoBYb8N4VKOcD8AbXxM5GGSYI5IMLx184XcIZv5KinRC1C+1NnQ5M4
	 7SI1pn9Avpgz9pz5lNtocceXLZnXSeGWILH9i6voM+l/7VDX2JCDHW2Y/DCn3qig6qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037506;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lK7gfjqwhuElvrG7/0botuXXbl34I+qMYs1h4mIYMEw=;
	b=zhPv4wE1CfDIVkIUkzSoAhvGFqpXPYQ31z/rydoflgef7y8M6I0Fwc/RH0KATdbbCKQ9
	 2yIeGRx3RZo2EC2UHNzPCTr//9q4JxOO02IXvUJG/xSkl8GSovqJxk4m1Bbws71qi5/VQ
	 noQlJClkjDsftQrTN3968vkTcjnzvjdDDwL6KNyreVIpWVbAtYL01iBh3sTFSA/MqBX/o
	 cfrRmuOwBPUSsRPTt+wfFEyLIYRFReFos4x1ntyq/Ir3QbYSH16HFQsaAdN6c/rUu4B9N
	 p1T9IxjkhKd7zV4RPyYvVpKXv7edhmTEIt+ST4h5U1ngnca4WmMXdOfp+gvR7W0N6AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hOjNqtP1;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IgupXdx8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2D6606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2D6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hOjNqtP1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IgupXdx8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796037506;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lK7gfjqwhuElvrG7/0botuXXbl34I+qMYs1h4mIYMEw=;
	b=hOjNqtP1fzaWSsqzfmGTKKi0naAz2Fg36mrmrey49zsWPjhdWxw3ZCnRGpmAi37FEwzhkt
	3pSCcEON0Df2C2fGqYuwdwkYfXD7WXTpVfFcgOTMaVay2hn6sjIdHq06IWo28hLyhDog2r
	OwTjb/kbzxP2esX/LBQr13hklkw+u1Y=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-93-HRBddyTfNWuEXrDFunpbTA-1; Mon, 30 Nov 2026 11:18:22 +0000
X-MC-Unique: HRBddyTfNWuEXrDFunpbTA-1
X-Mimecast-MFC-AGG-ID: HRBddyTfNWuEXrDFunpbTA_1796037502
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-499ca65ae87so4914536f8f.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796037501; x=1796642301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lK7gfjqwhuElvrG7/0botuXXbl34I+qMYs1h4mIYMEw=;
        b=IgupXdx8DQiFq5rJqWDbKEWkFYa5/FeZ1bSMhbQbje+jJ4WpKyIWI+NKraI+mXRy8O
         FkZVhPtFfIGB64NuZyFS4HcDk3vcWjwva/kMSYdOPxMdix1+1Dlify2ry+w1RuOMgs2i
         KIqMFOZeKX3M6pGBKOJjAwo/UsD8cyJjCuS5cOVtLr0ThwuT3Tz+PQ2iUJzUpB7fnGEc
         gd5RSw1SR+stFQJHF61amQ7gaBFSeBz2dPtQEjAUwmAT5pJYcatBLMUzKJM9YTAv/Yj9
         PjwpuC47hHPP9UukOqHaiOIbXKPpJyTFKu1ZAVP0NTh24RxrDjK+7JXk9jHEPM9XuS90
         egaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037501; x=1796642301;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lK7gfjqwhuElvrG7/0botuXXbl34I+qMYs1h4mIYMEw=;
        b=AIgZdpKCWa/qrEaQfEC++vIVy+oWTX1IX2ZyFV6zycNIFJ+acNwHsFm/+vaquV1m+n
         MeTbiGHOgprrtLtAgEj7G/UCtYx7boj8VAKuqyA234jv3/1MnMji/j7slFpBstbyI+fQ
         u4N+IAFzNfZjSp7v472vGqG2xGifQP5RBX34BHdBMik8KRlpx071HFWncdjOmoUhTPl5
         YgzcVOXrFhppoQMrjCzzpYJBX4wCkXwECDwGvfU/Q0zksQOMhneYI71/+VT4wkDTgmAx
         TaxusZPPCw14OW+HMqfT3U1WfeuFtnk6Y5ZUSPokemaBr+5A/8baeXpzUwETPI4hMPgQ
         XbNQ==
X-Forwarded-Encrypted: i=1; AL+hErHxxTN5kcf4a376Kv9NBuRS8HoG8wUMuywtpsstaifVC/wlm8Gcb5Zbsgz5puHKc2I9feQIP2E=@vger.kernel.org
X-Gm-Message-State: APuU4Z80pwkoJXvzLkKjBJIaRJuKK7DkBNGrjFydJJHUsBF8o9zYGd2w
	h5dxkWk1j1qJWC4FLEAxUUyJWRmzNMudQwpIl0iW7otUPd73TnStuZnrTlERFaYKKcyl/aODD7Y
	TYqIhITvlgf3jTwS71J1+C1EdP72qXJiqd47wtN7rej3ZBlWbbBt3E1MAaXI534CZJQ==
X-Gm-Gg: AZFdTZdwh1ktANntk4ZkhMzrf83adZW91GAbHvxRSlaxV9GF3lPp/MPs/kNCjBPpW1l
	9OXEah/Vi/v8scQJRFtx+xXLp+YVf1AXjnTXMlyypb5eV8UjAUuwJYjLBCmtQZINN2Ed3p+2mFE
	pSF5GpW1huqLcLZCAq9A0hfXuTvTEWlVGySF2mvCNQtTDtsGCHG47+5W8lUjswrSQARCJqoUkPI
	c5SIdAe8upp6AX8pvfjQa688N9dKql12GArkyUCGV7Ojy5L35ZMfawhI0V+6FNZ8med5V9E8Tff
	/t1j4B7DaWzPo6csFAoWwTvAcdK7ZFSQqpN2R/GY9fEIkOv1L4RhAevU5C8jqZ+n4cxyfr04Uwq
	+elI4WZPBCZTIit2mC4/E7e2qc7CksRo6l8r4z4Dril7pQe5u3b0gMa2deSJEJmXi9bealhJt37
	wdGJOobDoVhkMuG64xwow350KSya3gZB+tvbaC9juzqugD
X-Received: by 2002:a05:6000:2681:b0:4a7:dcc2:a36f with SMTP id ffacd0b85a97d-4aa5a2dc7bfmr87609199f8f.26.1796037501124;
        Mon, 30 Nov 2026 03:18:21 -0800 (PST)
X-Received: by 2002:a05:6000:2681:b0:4a7:dcc2:a36f with SMTP id ffacd0b85a97d-4aa5a2dc7bfmr87609091f8f.26.1796037500369;
        Mon, 30 Nov 2026 03:18:20 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm67569820f8f.39.2026.11.30.03.18.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:18:19 -0800 (PST)
Message-ID: <8ce868aa-76d8-43e1-b89c-4e7e2e136cb3@redhat.com>
Date: Mon, 30 Nov 2026 12:18:17 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v19 00/15] net: introduce QUIC infrastructure and
 core subcomponents
To: Xin Long <lucien.xin@gmail.com>, network dev <netdev@vger.kernel.org>,
 quic@lists.linux.dev
Cc: davem@davemloft.net, kuba@kernel.org, Eric Dumazet <edumazet@kernel.org>,
 Simon Horman <horms@kernel.org>, Stefan Metzmacher <metze@samba.org>,
 Moritz Buhl <mbuhl@openbsd.org>, Tyler Fanelli <tfanelli@redhat.com>,
 Pengtao He <hepengtao@xiaomi.com>, Thomas Dreibholz <dreibh@simula.no>,
 Jamie Bainbridge <jamie.bainbridge@gmail.com>, linux-cifs@vger.kernel.org,
 Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>,
 Tom Talpey <tom@talpey.com>, kernel-tls-handshake@lists.linux.dev,
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
 Steve Dickson <steved@redhat.com>, Hannes Reinecke <hare@suse.de>,
 Alexander Aring <aahringo@redhat.com>, David Howells <dhowells@redhat.com>,
 Matthieu Baerts <matttbe@kernel.org>, John Ericson <mail@johnericson.me>,
 Cong Wang <xiyou.wangcong@gmail.com>, "D . Wythe"
 <alibuda@linux.alibaba.com>, Jason Baron <jbaron@akamai.com>,
 illiliti <illiliti@protonmail.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
 Daniel Stenberg <daniel@haxx.se>,
 Andy Gospodarek <andrew.gospodarek@broadcom.com>,
 mef@scarletmail.rutgers.edu, paul@jakma.org,
 Kuniyuki Iwashima <kuniyu@google.com>
References: <cover.1795393690.git.lucien.xin@gmail.com>
 <CADvbK_ebg6ZP0WXDhzGETdkiEVg348bDP4p+GQeNGFmNn7Q2Qg@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CADvbK_ebg6ZP0WXDhzGETdkiEVg348bDP4p+GQeNGFmNn7Q2Qg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/25/26 18:05, Xin Long wrote:
> On Sun, Nov 22, 2026 at 7:29 PM Xin Long <lucien.xin@gmail.com> wrote:
>>
>> Introduction
>> ============
>>
>> The QUIC protocol, defined in RFC 9000, is a secure, multiplexed transport
>> built on top of UDP. It enables low-latency connection establishment,
>> stream-based communication with flow control, and supports connection
>> migration across network paths, while ensuring confidentiality, integrity,
>> and availability.
>>
>> This implementation introduces QUIC support in Linux Kernel, offering
>> several key advantages:
>>
>> - In-Kernel QUIC Support for Subsystems: Enables kernel subsystems
>>    such as SMB and NFS to operate over QUIC with minimal changes. Once the
>>    handshake is complete via the net/handshake APIs, data exchange proceeds
>>    over standard in-kernel transport interfaces.
>>
>> - Standard Socket API Semantics: Implements core socket operations
>>    (listen(), accept(), connect(), sendmsg(), recvmsg(), close(),
>>    getsockopt(), setsockopt(), getsockname(), and getpeername()),
>>    allowing user space to interact with QUIC sockets in a familiar,
>>    POSIX-compliant way.
>>
>> - ALPN-Based Connection Dispatching: Supports in-kernel ALPN
>>    (Application-Layer Protocol Negotiation) routing, allowing demultiplexing
>>    of QUIC connections across different user-space processes based
>>    on the ALPN identifiers.
>>
>> - Performance Enhancements: Handles all control messages in-kernel
>>    to reduce syscall overhead, incorporates zero-copy mechanisms such as
>>    sendfile() to minimize data movement, and is also structured to support
>>    future crypto hardware offloads.
>>
>> This implementation offers fundamental support for the following RFCs:
>>
>> - RFC9000 - QUIC: A UDP-Based Multiplexed and Secure Transport
>> - RFC9001 - Using TLS to Secure QUIC
>> - RFC9002 - QUIC Loss Detection and Congestion Control
>> - RFC9221 - An Unreliable Datagram Extension to QUIC
>> - RFC9287 - Greasing the QUIC Bit
>> - RFC9368 - Compatible Version Negotiation for QUIC
>> - RFC9369 - QUIC Version 2
>>
>> The socket APIs for QUIC follow the RFC draft [1]:
>>
>> - The Sockets API Extensions for In-kernel QUIC Implementations
>>
>> Implementation
>> ==============
>>
>> The central design is to implement QUIC within the kernel while delegating
>> the handshake to userspace.
>>
>> Only the processing and creation of raw TLS Handshake Messages are handled
>> in userspace, facilitated by a TLS library like GnuTLS. These messages are
>> exchanged between kernel and userspace via sendmsg() and recvmsg(), with
>> cryptographic details conveyed through control messages (cmsg).
>>
>> The entire QUIC protocol, aside from the TLS Handshake Messages processing
>> and creation, is managed in the kernel. Rather than using an Upper Layer
>> Protocol (ULP) layer, this implementation establishes a socket of type
>> IPPROTO_QUIC (similar to IPPROTO_MPTCP), operating over UDP tunnels.
>>
>> For kernel consumers, they can initiate a handshake request from the kernel
>> to userspace using the existing net/handshake netlink. The userspace
>> component, such as tlshd service [2], then manages the processing
>> of the QUIC handshake request.
>>
>> - Handshake Architecture:
>>
>>    ┌──────┐  ┌──────┐
>>    │ APP1 │  │ APP2 │ ...
>>    └──────┘  └──────┘
>>    ┌──────────────────────────────────────────┐
>>    │     {quic_client/server_handshake()}     │<─────────────┐
>>    └──────────────────────────────────────────┘       ┌─────────────┐
>>     {send/recvmsg()}      {set/getsockopt()}          │    tlshd    │
>>     [CMSG handshake_info] [SOCKOPT_CRYPTO_SECRET]     └─────────────┘
>>                           [SOCKOPT_TRANSPORT_PARAM_EXT]    │   ^
>>                  │ ^                  │ ^                  │   │
>>    Userspace     │ │                  │ │                  │   │
>>    ──────────────│─│──────────────────│─│──────────────────│───│───────
>>    Kernel        │ │                  │ │                  │   │
>>                  v │                  v │                  v   │
>>    ┌──────────────────┬───────────────────────┐       ┌─────────────┐
>>    │ protocol, timer, │ socket (IPPROTO_QUIC) │<──┐   │ handshake   │
>>    │                  ├───────────────────────┤   │   │netlink APIs │
>>    │ common, family,  │ outqueue  |  inqueue  │   │   └─────────────┘
>>    │                  ├───────────────────────┤   │      │       │
>>    │ stream, connid,  │         frame         │   │   ┌─────┐ ┌─────┐
>>    │                  ├───────────────────────┤   │   │     │ │     │
>>    │ path, pnspace,   │         packet        │   │───│ SMB │ │ NFS │...
>>    │                  ├───────────────────────┤   │   │     │ │     │
>>    │ cong, crypto     │       UDP tunnels     │   │   └─────┘ └─────┘
>>    └──────────────────┴───────────────────────┘   └──────┴───────┘
>>
>> - User Data Architecture:
>>
>>    ┌──────┐  ┌──────┐
>>    │ APP1 │  │ APP2 │ ...
>>    └──────┘  └──────┘
>>     {send/recvmsg()}   {set/getsockopt()}              {recvmsg()}
>>     [CMSG stream_info] [SOCKOPT_KEY_UPDATE]            [EVENT conn update]
>>                        [SOCKOPT_CONNECTION_MIGRATION]  [EVENT stream update]
>>                        [SOCKOPT_STREAM_OPEN/RESET/STOP]
>>                  │ ^               │ ^                     ^
>>    Userspace     │ │               │ │                     │
>>    ──────────────│─│───────────────│─│─────────────────────│───────────
>>    Kernel        │ │               │ │                     │
>>                  v │               v │  ┌──────────────────┘
>>    ┌──────────────────┬───────────────────────┐
>>    │ protocol, timer, │ socket (IPPROTO_QUIC) │<──┐{kernel_send/recvmsg()}
>>    │                  ├───────────────────────┤   │{kernel_set/getsockopt()}
>>    │ common, family,  │ outqueue  |  inqueue  │   │{kernel_recvmsg()}
>>    │                  ├───────────────────────┤   │
>>    │ stream, connid,  │         frame         │   │   ┌─────┐ ┌─────┐
>>    │                  ├───────────────────────┤   │   │     │ │     │
>>    │ path, pnspace,   │         packet        │   │───│ SMB │ │ NFS │...
>>    │                  ├───────────────────────┤   │   │     │ │     │
>>    │ cong, crypto     │       UDP tunnels     │   │   └─────┘ └─────┘
>>    └──────────────────┴───────────────────────┘   └──────┴───────┘
>>
>> Interface
>> =========
>>
>> This implementation supports a mapping of QUIC into sockets APIs. Similar
>> to TCP and SCTP, a typical Server and Client use the following system call
>> sequence to communicate:
>>
>>      Client                             Server
>>    ──────────────────────────────────────────────────────────────────────
>>    sockfd = socket(IPPROTO_QUIC)      listenfd = socket(IPPROTO_QUIC)
>>    bind(sockfd)                       bind(listenfd)
>>                                       listen(listenfd)
>>    connect(sockfd)
>>    quic_client_handshake(sockfd)
>>                                       sockfd = accept(listenfd)
>>                                       quic_server_handshake(sockfd, cert)
>>
>>    sendmsg(sockfd)                    recvmsg(sockfd)
>>    close(sockfd)                      close(sockfd)
>>                                       close(listenfd)
>>
>> Please note that quic_client_handshake() and quic_server_handshake()
>> functions are currently sourced from libquic [3]. These functions are
>> responsible for receiving and processing the raw TLS handshake messages
>> until the completion of the handshake process.
>>
>> For utilization by kernel consumers, it is essential to have tlshd
>> service [2] installed and running in userspace. This service receives
>> and manages kernel handshake requests for kernel sockets. In the kernel,
>> the APIs closely resemble those used in userspace:
>>
>>      Client                             Server
>>    ────────────────────────────────────────────────────────────────────────
>>    __sock_create(IPPROTO_QUIC, &sock)  __sock_create(IPPROTO_QUIC, &sock)
>>    kernel_bind(sock)                   kernel_bind(sock)
>>                                        kernel_listen(sock)
>>    kernel_connect(sock)
>>    tls_client_hello_x509(args:{sock})
>>                                        kernel_accept(sock, &newsock)
>>                                        tls_server_hello_x509(args:{newsock})
>>
>>    kernel_sendmsg(sock)                kernel_recvmsg(newsock)
>>    sock_release(sock)                  sock_release(newsock)
>>                                        sock_release(sock)
>>
>> Please be aware that tls_client_hello_x509() and tls_server_hello_x509()
>> are APIs from net/handshake/. They are used to dispatch the handshake
>> request to the userspace tlshd service and subsequently block until the
>> handshake process is completed.
>>
>> Use Cases
>> =========
>>
>> - Samba
>>
>>    Stefan Metzmacher has integrated Linux QUIC into Samba for both client
>>    and server roles [4].
>>
>> - tlshd
>>
>>    The tlshd daemon [2] facilitates Linux QUIC handshake requests from
>>    kernel sockets. This is essential for enabling protocols like SMB
>>    and NFS over QUIC.
>>
>> - curl
>>
>>    Linux QUIC is being integrated into curl [5] for HTTP/3. Example usage:
>>
>>    # curl --http3-only https://nghttp2.org:4433/
>>    # curl --http3-only https://www.google.com/
>>    # curl --http3-only https://facebook.com/
>>    # curl --http3-only https://outlook.office.com/
>>    # curl --http3-only https://cloudflare-quic.com/
>>
>> - httpd-portable
>>
>>    Moritz Buhl has deployed an HTTP/3 server over Linux QUIC [6] that is
>>    accessible via Firefox and curl:
>>
>>    https://d.moritzbuhl.de/pub
>>
>> - NetPerfMeter
>>
>>    The latest NetPerfMeter release supports Linux QUIC and can be used to
>>    run performance evaluations [10].
>>
>> Test Coverage
>> =============
>>
>> The Coverage (gcov) of Functional and Interop Tests:
>>
>> https://d.moritzbuhl.de/lcov
>>
>> - Functional Tests
>>
>>    The libquic self-tests (make check) pass on all major architectures:
>>    x86_64, i386, s390x, aarch64, ppc64le.
>>
>> - Interop tests
>>
>>    Interoperability was validated using the QUIC Interop Runner [7] against
>>    all major userland QUIC stacks. Results are available at:
>>
>>    https://d.moritzbuhl.de/
>>
>> - Fuzzing via Syzkaller
>>
>>    Syzkaller has been running kernel fuzzing with QUIC for weeks using
>>    tests/syzkaller/ in libquic [3].
>>
>> - Performance Testing
>>
>>    Performance was benchmarked using iperf [8] over a 100G NIC using
>>    various MTUs and packet sizes:
>>
>>    - QUIC vs. kTLS:
>>
>>      UNIT        size:1024      size:4096      size:16384     size:65536
>>      Gbits/sec   QUIC | kTLS    QUIC | kTLS    QUIC | kTLS    QUIC | kTLS
>>      ────────────────────────────────────────────────────────────────────
>>      mtu:1500    2.27 | 3.26    3.02 | 6.97    3.36 | 9.74    3.48 | 10.8
>>      ────────────────────────────────────────────────────────────────────
>>      mtu:9000    3.66 | 3.72    5.87 | 8.92    7.03 | 11.2    8.04 | 11.4
>>
>>    - QUIC(disable_1rtt_encryption) vs. TCP:
>>
>>      UNIT        size:1024      size:4096      size:16384     size:65536
>>      Gbits/sec   QUIC | TCP     QUIC | TCP     QUIC | TCP     QUIC | TCP
>>      ────────────────────────────────────────────────────────────────────
>>      mtu:1500    3.09 | 4.59    4.46 | 14.2    5.07 | 21.3    5.18 | 23.9
>>      ────────────────────────────────────────────────────────────────────
>>      mtu:9000    4.60 | 4.65    8.41 | 14.0    11.3 | 28.9    13.5 | 39.2
>>
>>
>>    The performance gap between QUIC and kTLS may be attributed to:
>>
>>    - The absence of Generic Segmentation Offload (GSO) for QUIC.
>>    - An additional data copy on the transmission (TX) path.
>>    - Extra encryption required for header protection in QUIC.
>>    - A longer header length for the stream data in QUIC.
>>
>> Patches
>> =======
>>
>> Note: This implementation is organized into five parts and submitted across
>> two patchsets for review. This patchset includes Parts 1–2, while Parts 3–5
>> will be submitted in a subsequent patchset. For complete series, see [9].
>>
>> 1. Infrastructure (2):
>>
>>    net: define IPPROTO_QUIC and SOL_QUIC constants
>>    net: build socket infrastructure for QUIC protocol
>>
>> 2. Subcomponents (13):
>>
>>    quic: provide common utilities and data structures
>>    quic: provide family ops for address and protocol
>>    quic: provide quic.h header files for kernel and userspace
>>    quic: add stream management
>>    quic: add connection id management
>>    quic: add path management
>>    quic: add congestion control
>>    quic: add packet number space
>>    quic: add crypto key derivation and installation
>>    quic: add crypto packet encryption and decryption
>>    quic: add timer management
>>    quic: add packet builder base
>>    quic: add packet parser base
>>
>> 3. Data Processing (8):
>>
>>    quic: add frame encoder and decoder base
>>    quic: implement outqueue transmission and flow control
>>    quic: implement outqueue sack and retransmission
>>    quic: implement inqueue receiving and flow control
>>    quic: implement frame creation functions
>>    quic: implement frame processing functions
>>    quic: implement packet creation functions
>>    quic: implement packet processing functions
>>
>> 4. Socket APIs (6):
>>
>>    quic: support bind/listen/connect/accept/close()
>>    quic: support sendmsg() and recvmsg()
>>    quic: support socket options related to interaction after handshake
>>    quic: support socket options related to settings prior to handshake
>>    quic: support socket options related to setup during handshake
>>    quic: support socket ioctls and socket dump via procfs
>>
>> 5. Documentation and Selftests (3):
>>
>>    Documentation: describe QUIC protocol interface in quic.rst
>>    quic: create sample test using handshake APIs for kernel consumers
>>    selftests: net: add tests for QUIC protocol
>>
>> Notice: The QUIC module is currently labeled as "EXPERIMENTAL".
>>
>> All contributors are recognized in the respective patches with the tag of
>> 'Signed-off-by:'. Special thanks to Moritz Buhl and Stefan Metzmacher whose
>> practical use cases and insightful feedback have been instrumental in
>> shaping the design and advancing the development.
>>
>> References
>> ==========
>>
>> [1]  https://datatracker.ietf.org/doc/html/draft-lxin-quic-socket-apis
>> [2]  https://github.com/oracle/ktls-utils
>> [3]  https://github.com/lxin/quic
>> [4]  https://gitlab.com/samba-team/samba/-/merge_requests/4019
>> [5]  https://github.com/moritzbuhl/curl/tree/linux_curl
>> [6]  https://github.com/moritzbuhl/httpd-portable
>> [7]  https://github.com/quic-interop/quic-interop-runner
>> [8]  https://github.com/lxin/iperf
>> [9]  https://github.com/lxin/net-next/commits/quic/
>> [10] https://www.nntb.no/~dreibh/netperfmeter/
>>
>> Changes in v2-v19: See individual patch changelogs for details.
>>
>> Xin Long (15):
>>    net: define IPPROTO_QUIC and SOL_QUIC constants
>>    net: build socket infrastructure for QUIC protocol
>>    quic: provide common utilities and data structures
>>    quic: provide family ops for address and protocol
>>    quic: provide quic.h header files for kernel and userspace
>>    quic: add stream management
>>    quic: add connection id management
>>    quic: add path management
>>    quic: add congestion control
>>    quic: add packet number space
>>    quic: add crypto key derivation and installation
>>    quic: add crypto packet encryption and decryption
>>    quic: add timer management
>>    quic: add packet builder base
>>    quic: add packet parser base
>>
>>   Documentation/networking/ip-sysctl.rst        |   39 +
>>   MAINTAINERS                                   |    9 +
>>   include/linux/quic.h                          |   38 +
>>   include/linux/socket.h                        |    1 +
>>   include/trace/events/sock.h                   |    3 +-
>>   include/uapi/linux/in.h                       |    2 +
>>   include/uapi/linux/quic.h                     |  242 +++
>>   net/Kconfig                                   |    1 +
>>   net/Makefile                                  |    1 +
>>   net/quic/Kconfig                              |   37 +
>>   net/quic/Makefile                             |    9 +
>>   net/quic/common.c                             |  567 +++++++
>>   net/quic/common.h                             |  220 +++
>>   net/quic/cong.c                               |  292 ++++
>>   net/quic/cong.h                               |  144 ++
>>   net/quic/connid.c                             |  313 ++++
>>   net/quic/connid.h                             |  191 +++
>>   net/quic/crypto.c                             | 1324 +++++++++++++++++
>>   net/quic/crypto.h                             |  104 ++
>>   net/quic/family.c                             |  441 ++++++
>>   net/quic/family.h                             |   48 +
>>   net/quic/packet.c                             | 1093 ++++++++++++++
>>   net/quic/packet.h                             |  109 ++
>>   net/quic/path.c                               |  608 ++++++++
>>   net/quic/path.h                               |  192 +++
>>   net/quic/pnspace.c                            |  273 ++++
>>   net/quic/pnspace.h                            |  201 +++
>>   net/quic/protocol.c                           |  405 +++++
>>   net/quic/protocol.h                           |   57 +
>>   net/quic/socket.c                             |  693 +++++++++
>>   net/quic/socket.h                             |  243 +++
>>   net/quic/stream.c                             |  426 ++++++
>>   net/quic/stream.h                             |  133 ++
>>   net/quic/timer.c                              |  154 ++
>>   net/quic/timer.h                              |   45 +
>>   tools/include/uapi/linux/in.h                 |    2 +
>>   .../perf/trace/beauty/include/linux/socket.h  |    1 +
>>   usr/include/Makefile                          |    1 +
>>   38 files changed, 8661 insertions(+), 1 deletion(-)
>>   create mode 100644 include/linux/quic.h
>>   create mode 100644 include/uapi/linux/quic.h
>>   create mode 100644 net/quic/Kconfig
>>   create mode 100644 net/quic/Makefile
>>   create mode 100644 net/quic/common.c
>>   create mode 100644 net/quic/common.h
>>   create mode 100644 net/quic/cong.c
>>   create mode 100644 net/quic/cong.h
>>   create mode 100644 net/quic/connid.c
>>   create mode 100644 net/quic/connid.h
>>   create mode 100644 net/quic/crypto.c
>>   create mode 100644 net/quic/crypto.h
>>   create mode 100644 net/quic/family.c
>>   create mode 100644 net/quic/family.h
>>   create mode 100644 net/quic/packet.c
>>   create mode 100644 net/quic/packet.h
>>   create mode 100644 net/quic/path.c
>>   create mode 100644 net/quic/path.h
>>   create mode 100644 net/quic/pnspace.c
>>   create mode 100644 net/quic/pnspace.h
>>   create mode 100644 net/quic/protocol.c
>>   create mode 100644 net/quic/protocol.h
>>   create mode 100644 net/quic/socket.c
>>   create mode 100644 net/quic/socket.h
>>   create mode 100644 net/quic/stream.c
>>   create mode 100644 net/quic/stream.h
>>   create mode 100644 net/quic/timer.c
>>   create mode 100644 net/quic/timer.h
>>
>> --
>> 2.47.1
>>
> I've reviewed the Clashiko report:
> 
>    https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1795393690.git.lucien.xin%40gmail.com
> 
> and commented on all findings across the patches.
> 
> There's only 1 Medium finding (04/15) is legit. Given its very low
> practical risk, I can address it in a subsequent patchset when adding
> a similar case.
I agree that is better handled as a follow-up. I think even the shared
random init should be addressed, but I think that even that should be
a follow-up. My understanding is that always performing the rand init
at accept time should address sashiko concerns.

/P
