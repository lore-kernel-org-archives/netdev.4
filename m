Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.209.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479902;
	b=yX5r2Z7AcvQTnqWN1koLnZRuv1/6d3gJe35fYFdeTdIG1Bt/3RqZSRN/sgPM6MNml03R
	 Rza3Co+e6oXjQrwku8+OmE9maK2av7UDa1YwfRFDCcJOowOirmWx6OjHgBLJzk8p1G49Y
	 XfIALJMtjkDOWb6TYz4jpaWkRi8OH5EoF3y3XEMREoibbhcRJnNxMVFV5UKHOa1cYRW0H
	 Mep2ZuhZI1uGkEQ5qlol+HGzmYsbgCB5kA92/0qn3Q30fAiaHGAUmEKPPIMGnX6/O6+As
	 v+Ck5rfy34cK2xO6M5YGPOn45XXVX27W8cIh/jaAzK2FnfulRrYVKJwEJYX7Tm9cLOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479902;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Industry-Invention:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-CM-Envelope:X-AuthUser:
	 X-CM-Analysis:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=mb/Pf/HlZhCbRZIx9SewdSLwTfo27lsp9vNj3ssW3jQ=;
	b=h3VfWyddxJkcltFwVClEk06+NbG9cfA1bU/yocc/xSGlLUIf6o6jDh0iFT7cioVjc02M
	 rlKTy/kHrFb1fm+I947Dgv27EuZnSaqo15KmJ0Fe0l4WPxtsqsjIuDtudPHujdBQxQZC3
	 BYxmK01h72AysoFU8TeAIdCA9lHI57lUxbdAG4dPzosXaRamlsLN997QUwzxf9kqiFIpu
	 U+mCLBPEmlFmz+WgM+3lS31RORpUn+WqRgu9nR4u2kkCUvg/WvY+cbditZo86JLvvGlmA
	 3bCja0VdCcTn/53wdZ+xskxSxxsHr4c8vQ4VdVPwLCEUCdWdWzwohUPwLUs2U0tVXVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kairaprime.com;
	spf=pass smtp.mailfrom=kairaprime.com;
	dkim=pass header.d=kairaprime.com header.i=@kairaprime.com header.a=rsa-sha256 header.s=hostingermail-a header.b=NGgn27c7;
	arc=none smtp.remote-ip=23.83.209.24
Received: from buffalo.birch.relay.mailchannels.net (buffalo.birch.relay.mailchannels.net [23.83.209.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E117F606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 14:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E117F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kairaprime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kairaprime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kairaprime.com header.i=@kairaprime.com header.a=rsa-sha256 header.s=hostingermail-a header.b=NGgn27c7
X-Sender-Id: hostingeremail|x-authuser|ufuk@kairaprime.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 727FA42700
	for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 14:11:35 +0000 (UTC)
Received: from fir8.relay.mail.hostinger.com (100-96-5-150.trex-nlb.outbound.svc.cluster.local [100.96.5.150])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id F02664132E
	for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 14:11:34 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|ufuk@kairaprime.com
X-MC-Relay: Neutral
X-MailChannels-SenderId: hostingeremail|x-authuser|ufuk@kairaprime.com
X-MailChannels-Auth-Id: hostingeremail
X-Industry-Invention: 5b8595981b306009_1796479895340_4288900703
X-MC-Loop-Signature: 1796479895340:3320640856
X-MC-Ingress-Time: 1796479895340
Received: from fir8.relay.mail.hostinger.com (fir8.relay.mail.hostinger.com
 [148.222.54.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.5.150 (trex/8.0.2);
	Sat, 05 Dec 2026 14:11:35 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibmV0ZGV2QHZnZXIua2VybmVsLm9yZyIsInRlbmF
	udCI6InVmdWs9a2FpcmFwcmltZS5jb20iLCJ4X2N1c3RvbWVyIjoidWZ1a0BrYWlyYXByaW1lLm
	NvbSJ9
X-Hostinger-Mail-Id: c65efcd3f0b511f1bc77bc241188ec74
Received: from smtp.hostinger.com (94.110.69.244)
  by smtp.hostinger.com (KumoMTA ::ffff:127.0.0.1) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id c65efcd3f0b511f1bc77bc241188ec74 for <netdev@vger.kernel.org>;
  Sat, 5 Dec 2026 14:11:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kairaprime.com;
	s=hostingermail-a; t=1796479893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mb/Pf/HlZhCbRZIx9SewdSLwTfo27lsp9vNj3ssW3jQ=;
	b=NGgn27c79RtipaYTsV/8JWTuBpkeZdaX1nPKtJGPu1UKyAJwNxgExhFpd166h9p2h5XhYl
	lA8ziG8LgokR3sTIT+lfFoKnAwl1e4taskKUNdiikc0uhZ/H4YWN+PKkd5OVyozpZyCRis
	mN+oXcXg0a/cAMZKYS1VATBqGGpBneTNmqeaXoE0FBXvB/NMhOvX4GkSyBykxAbu4rP0io
	gRaFsfJm6skjMM3qBQlxL3jxLOHAC5pGYRq5RKL77UhTr5yijLlbCe7siz+NoolTWo+l8n
	Xvdt2doPpL7nW4uBjJoKMbBT6FPq0BJAROZc1RwBxnr9qetscYlhlWzTSRb4+A==
X-CM-Envelope: MS4xfIVur16yZq5EV/+r8VZkRuKhcPksYYl9a9htRp2zqpr0R/c8D24QH6QD0ltLD1s35E1svwfGnJAxaqBqyby08KKN8trjWcJarUW3m/vjhmynh8s5uIoo FO04XZEhF88deSjWX8jcCshxfOwSkFdSa4ka6zrRtAFYPc6y6nKkuvAF42HKzjgyjcOtnMfuhYSXsd++VSmT4p112iZTOFhEV01M21/3CKjMuBFZXbV6uWPY /7FcJztfaPsYYPEF4hlhiFnBdgbQfpLr/NJUonlLAdh30JQoXNMAYwLNp8DspzCSUPwIw1RGYF9RqvlfrVzTzHfhgE48XaL080GMtCawA9O0ZUWT5lgU7h72 kluQzvynFLuw9NcQHuyMcs6mG4QVoDOOt6p+c2XO1qcrU+gI3aM=
X-AuthUser: ufuk@kairaprime.com
X-CM-Analysis: v=2.4 cv=CoDtcW4D c=1 sm=1 tr=0 ts=6b141b95 a=j1xvbcE0a2Xj2/IcAejDdQ==:117 a=j1xvbcE0a2Xj2/IcAejDdQ==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=SbHULL-TUm-zD8PSbaMA:9 a=QEXdDO2ut3YA:10
Received: from [127.0.1.1] ([94.110.69.244])
	by smtp.hostinger.com with ESMTPSA
	id GC4tBZQbFGsbZDYAms3YdA
	(envelope-from <ufuk@kairaprime.com>); Sat, 05 Dec 2026 14:11:32 +0000
From: Ufuk Kazan <ufuk@kairaprime.com>
To: Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
 linux-usb@vger.kernel.org, linux-pci@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [BUG] thunderbolt: Titan Ridge (8086:15ea) hard platform hang
 under thunderbolt_net RX load; BIOS-enabled ASPM L1 + LTR survive
 pcie_aspm=off
In-Reply-To: <179646396933.3956466.15961095004833114090@kairaprime.com>
References: <179646396933.3956466.15961095004833114090@kairaprime.com>
Date: Sat, 05 Dec 2026 15:11:31 +0100
Message-ID: <179647989176.872911.14603165681111567690@kairaprime.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Correction to my report below: the XPS rows for ring 2048 and 4096
were not valid. A leftover modprobe.d file kept the module at
ring_size=1024 during those runs. I re-ran them with the ring size
verified after each reboot (20 s, 2 streams per direction, uncapped):

  XPS RX at ring 1024 / 2048 / 4096:
    from ZBook-A, one link:      66 /   0 /   0 errors/GB  (~1.7 GB/s)
    from ZBook-B, one link:      17 /   0 /   0 errors/GB  (~1.7 GB/s)
    both links at once, link A: 475 /   0 /   0 err/GB (1.09/1.38/1.38 GB/s)
    both links at once, link B: 331 /   0 /   0 errors/GB  (~1.4 GB/s)

So on the TB4 side a 2048-entry ring removes the receive errors
completely, also with both links loaded; 4096 adds nothing. The ZBook
numbers (ring 256 vs 1024) and the rest of the report stand.

Ufuk Kazan
