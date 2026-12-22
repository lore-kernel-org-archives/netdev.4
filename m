Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964831;
	b=XqXsS+HS+fM/Z/PvC0NIqW1h2IjGNcC6KMZQXx4L08Gsz8NwFaJKERo2InWMkokwHyuX
	 iPjRl25VaduiKzXe3uQKzUvvRHraw1J36DBrknblwif1ZecS5orudYLgJ+8y4C8ft4v1h
	 nFl5DMmNt46gooP9B0R0nl+XNNHxQtxxmttA3TILW3DKkAPuAzJwDfWruZeqNIOMKHSce
	 NAMUl6ms06SfP47ONxSB1lsPlZs2AUr3+gSsU+4ez8Sps5nT08ObMQMwaw/gdjM+THsU3
	 mi/tJzCIBK4zHLzBJD/dNsp4GU54plYMuTvlWzCMsZwo9o1YiNDuS2XDKcrgdjbAkuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DjpP2AFd6p04EbEAM6gwtexslI7WHIJwBkmDnp0CWBw=;
	b=iTE9gtDRW3Avmr1iUH/ZmV+2fkoiXOqfoPobs/ap37jA0mqUJ6DlAng/eRGqvfcFJO1K
	 ZuI4+9Sj0hSAxN6NTDe+RREYUN/1TqZ1bqMGlLwe74otXVvyVK/9rRV2MD0/io0hqSWpv
	 4hTt2GRBLhrvlA70pfMhoTg14CxeKLaMNScIUeUJBfzaMv16O4FSsMjES4WW3fd9lKx62
	 mHQl66+mB5dqN0NcGzM6vO7ckY1FqOiB0fuwZ9+YoMKOVFOgGzNo7UCb9hOmswJdhUavc
	 vjMHQSq7aPKfNE1ATkopTI54emEo+jFrnA68Z90f16Vs7gcasNO5mgx5sqjaAo+yyaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GdC3FnHw;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B88D606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 18:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B88D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GdC3FnHw
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso652323a12.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 10:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797964830; x=1798569630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DjpP2AFd6p04EbEAM6gwtexslI7WHIJwBkmDnp0CWBw=;
        b=GdC3FnHwjGyy1DwUdBWASPRKSxd3paW3kfHS65+KBAAC8fsp2sZVel0kfJ60mjTwP9
         gwAkcsnU2q626bzGOLBhlabARjKHLJIBlYPMrl7iZK+2U9GsXO5m6Kuw4foiEfXDIzhh
         A/v7nk1TI+LFlDb4mOe4UJg3T78aavAdwzjwjpiVU4kFHF2UMKGD+XtZ1WW48shxIGPY
         lVlPmto7tvTFfqGNI+ltLHKo27fvJcrXRBydp3Fh2lflu4BAYPE7sL5YLoqESuLDkUUL
         MXVva4uSfSuzPro1Zqo8FlBjBBIs6s/7zDZHx4xEN4PPkQuNEsug9xhcuWbDCgoSGXi8
         5/sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964830; x=1798569630;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DjpP2AFd6p04EbEAM6gwtexslI7WHIJwBkmDnp0CWBw=;
        b=1G1Pr1EqrdeoE4ePy9PqM8tvBAT0mKhcadlPlXRYNQAcwCDMRdkCjc4aCoaaXs614i
         UNDj2xZ+S7naUCJfVYWgYqG8NDcj4EPrwBvVjQpN0Q6nhu59U64xPOkvz5yZY2PSux7K
         JuXy2qOKSO86aggUVKHL/GRavfLRFJsq7j7B1Vk778Xe17H5WQoskGn70IrhrlxTEfVb
         LoT8PilAMxERWqPyhdLUnc+Q459RlTkEzg+XEvhto89jdBXuCkBI/WlEWjK3/2hqJY1c
         9HzQCRA1Th8J1Fa7cQ73pkoTJVHebMqaeKurbLG9vfoIq9UAF0wEcfXaaD72/vsMut5w
         V4xg==
X-Gm-Message-State: AB4q+uHIDF71Gp8ZIb08ke6qHFPkJRDtkQg5o6WbBhjK4JXRZvIFQbAR
	rlg/VZ/u+BKWV5J/xY+gXlzgZirjNgfciAHLbrR1xLxWetzhw8ARg4WXgpj0PHpT8jLj66h0LAw
	DXJc5YqA=
X-Gm-Gg: AZFdTZe41PgkfWdcqVYqCW7zRyEBsuBb4w6v7Klzoflsix/hA74+L74SGiKK+f/VpJs
	IORGKGas0t2PV00Vxom80nG8QsD59nrh9ceDyniyLXJxNQTGDmOju3KXWokxzKZzrle3rw3TL8k
	lHzUGheB7Gz3jEPOIKk30XQw99pHWDc5luquIfnMXho1P2ImO//x6OOJbrm5DgAfrJLKQQPdLLA
	FbUWggl9jLUJWFbkBLFm0Jfj1xnuwOXrzxds+yxhv/M1//miv2iS5gbs6ov6CFYqsJ46cT3CqYy
	AoYvzf63/Nc3g30A4LrIWTMcaDxJYQel8cuBGeiDEnCNE6+zzTg8PIV0WodHv5cmUyBXfzFDBce
	UHb7cH/yYZ7xS7BCcctC/heZYg5d5fPXOn0r8oShVTGD0UjKbpqaTGalY1M6EdioffhfLCVBkE3
	5wbbsM3A7/jIjEZPfJjWdviPwk/w0T91Ab4uXA677+36zxBAHAkCD4Pv/t51RJTxfnfHfhJ/6kP
	EXn75nbshrQpSXzA2A+qivKi2B0vmUc010lPUlXcF3KDK75LVYRP94YfvhYTQpVCc1c1rvdv4L4
	FT5Pw2PaqLL+znkNOMxjVsITjpb47nSJKhG9ZPxu/+wofcdo3Ndx5J/DOCwkrS8OhcjpFCqqNM7
	ZhN0S1TpiuHlCxIR1
X-Received: by 2002:a05:6a21:8203:b0:430:43f:26fd with SMTP id adf61e73a8af0-430dabf258emr2877154637.3.1797964829781;
        Tue, 22 Dec 2026 10:40:29 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm5504672a12.26.2026.12.22.10.40.29
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:40:29 -0800 (PST)
Date: Tue, 22 Dec 2026 10:40:27 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Subject: [ANNOUNCE] iproute2 v7.4.0 release
Message-ID: <20261222104027.15abd013@phoenix.local>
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

This is the regular release of iproute2 corresponding to the 7.4 kernel.

This cycle was mostly bug fixes, with a few small features.
Like other projects most of this came as the result of AI scans
and bug fixes.

One small note. A last minute change was done in how Anthropic
OSS Scanner results were tracked. Instead of using Reported-by,
the commit history was changed to just use plain text.

Highlights this cycle:
 * ip netns reports the network namespace cookie, and adds the
   "ip netns cookie" command
 * ip xfrm supports XFRM_POLICY_CPU_ACQUIRE
 * ip address accepts labeled proto arguments, and proto filters now
   skip addresses without a proto
 * ss no longer falls back to /proc for socket listing, and reads
   socket SELinux context only with -z
 * netlink sockets are connected to the kernel, and messages not sent
   by the kernel are ignored
 * tc and ip reject more invalid arguments instead of sending a bad
   request
 * JSON output fixes for mptcp limits, 64 bit sizes, array pretty
   printing and filtered addresses
 * many fixes for buffer overruns, double frees, use after free and
   uninitialized data in ip, tc, ss, devlink and the libraries
 * man page and usage corrections for ip, tc and ss

Download:
    https://www.kernel.org/pub/linux/utils/net/iproute2/iproute2-7.4.0.tar.gz

Repository for current release:
    https://github.com/shemminger/iproute2.git
    git://git.kernel.org/pub/scm/network/iproute2/iproute2.git

And future release (net-next):
    git://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git

Dave Seddon (36):
      libnetlink: zero padding in rta_addattr_l()
      libnetlink: zero padding in addattr_l()
      rt_names: do not write past the end of the name tables
      tc: netem: mark TCA_NETEM_CORR present for duplicate
      tc: actions: fail list and flush of an unknown action kind
      tc: return after usage() for help
      ip xfrm: copy only the mark payload in
      seg6local: fix crash when next-csid ends the command
      iproute_lwtunnel: stop encap xfrm parsing at an unknown word
      seg6local: accept lblen and nflen in either order
      tc: fix use-after-free in class show -g
      tc: fix double free in class show -g in batch mode
      ip: seg6: reject an invalid hmac key id
      ip: vti: keep the tunnel's device on change
      ip: link: return the afstats error
      ip: sr: refuse an hmac secret longer than 64 bytes
      ip: sr: show all of a 64 byte hmac secret
      ip: ila: do not send the request after a parse error
      ip: fou: do not send the request after a parse error
      ip: xfrm: match the whole GRE key in policy list and deleteall
      ip: xfrm: send an output-mark of 0 when it has a mask
      ip: l2tp: do not show the previous session's cookie
      ip: l2tp: stop when the tunnel cannot be added
      ip: macsec: show the replay window as unsigned
      ip: macsec: accept a replay window of 4294967295
      ip: l2tp: refuse a session_id with del tunnel
      ip: macsec: refuse an address with no port
      tc: ematch: accept a match that ends the command line
      tc: filter: do not ask for a parent in get on a block
      tc: flower: print the whole pfcp seid in JSON
      tc: actions: stop after a failed get or delete
      tc: police: say why rate with avrate is refused
      tc: tbf: compute the burst time from the 64-bit rate
      tc: red: send max_P 0xffffffff for a probability of 1
      tc: filter: refuse a pref above 65535 in show
      tc: refuse a handle that is not a number for basic, cgroup and matchall

David Ahern (2):
      Update kernel headers
      uapi: Import nsfs.h from last sync point

Fang Jiabao (2):
      ip route: use the request size as the limit when adding encap
      ip nexthop: use the request size as the limit when adding encap

Gabriel Goller (1):
      bridge: vni: fix typo in error message

Gopal Malaviya (1):
      lib/fs: fix cgroup2 path for cgroups outside the cgroup namespace

Hadrien Patte (1):
      json_writer: fix pretty printing of arrays

Ido Schimmel (2):
      ip: netns: report the network namespace cookie
      ip: netns: add "ip netns cookie" command

Kurt Van Dijck (2):
      ip address: allow labeled proto arguments
      ip address: proto filters rejects items without proto

Matthieu Baerts (NGI0) (1):
      mptcp: limits: fix JSON support

Nicolas Dichtel (1):
      ip-xfrm: add support for XFRM_POLICY_CPU_ACQUIRE

Pranav Tathe (1):
      ip-link: document BOND type options in man page

Prijesh Patel (2):
      man: ss.8: document delack timer name
      man: ip-neighbour.8: document protocol keyword

Stephen Hemminger (62):
      lib/fs: drop unused full argument from get_cgroup2_path
      lib: add root path argument to get_task_name
      ss: use get_task_name instead of parsing stat
      iptunnel: use worst case buffer for tunnel ioctls
      lib: don't build printf formats out of names
      rdma: don't build printf formats out of keys
      vdpa: don't build printf format out of vendor stats name
      uapi: update headers to 7.4 pre rc1
      uapi: update bpf.h
      lib: bound the hostname cache in resolve_address
      lib: do not truncate 64 bit size in json
      netlink: use a counter for sequence numbers
      netlink: ignore messages not sent by the kernel
      netlink: connect sockets to the kernel
      libnetlink: handle unpadded last message in receive loops
      libnetlink: do not read past datagram when recording dump
      ss: fix double close on sock_diag send failure
      ss: drop /proc fallback for socket listing
      ss: escape names chosen by the socket owner
      ss: size the TCPDIAG_FILE buffer to the record
      ss: replay all dumps in TCPDIAG_FILE
      ss: bound state and type name lookups
      ss: fix rpcbind service cache
      ss: read socket SELinux context only for -z
      ss: check owner before naming a netlink socket
      ss: keep following events after ENOBUFS
      ss: report a failed SCTP or MPTCP dump
      ip address: don't emit empty JSON objects for filtered addresses
      names: terminate the name returned by id_to_name()
      remove unnecessary cast of RTA_DATA()
      xfrm: report unknown object instead of usage
      tc: reject avpkt 0
      ip xfrm: fix buffer overrun in deleteall
      uapi: update bpf.h
      uapi: remove unused headers
      tc: NULL terminate the argv passed to parse_eopt_argv
      ip xfrm: drop dead buffer size comment
      ip: do not overflow the flush buffer with an oversized message
      devlink: fix double free in dev flash status
      devlink: bound the traffic class index from a rate reply
      devlink: vdpa: do not report a failed socket open as success
      ip: seg6: check getpass() for failure
      ip xfrm: do not send uninitialized stack in deleteall
      lib: grow the hostname cache to 256 entries
      lib: validate UTF-8 continuation bytes when escaping
      ss: don't report error if SCTP or MPTCP not loaded
      uapi: update to 7.4.0
      ip: lwtunnel: check for the seg6 HMAC TLV before reading it
      ip xfrm: check the attribute length before copying the key
      tc: ematch: bound the match index by the number of matches
      man: tc.8: fix escape and unbalanced bracket in OPTIONS
      man: tc-flower.8: drop stray .TP before NOTES
      man: tipc-socket.8: drop stray .TP before .SS headings
      man: tc.8: correct the OPTIONS synopsis
      tc: correct the options listed in usage
      man: tc.8: document -Version and -help
      ip: correct the options listed in usage
      man: ip.8: sync the synopsis with the parser
      ip route: do not crash on a congctl lock with no algorithm
      tc: flower: size the address buffer for a non-prefix mask
      tipc: bound the attribute type by the table it fills
      v7.4.0
