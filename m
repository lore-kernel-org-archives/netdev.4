Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475532;
	b=lIX3gL13p2UTisShUyHsRR2zTAHdZkz+PSsGxGjjuJnFjCnKLKH8poorx812kLZrgTls
	 oeS0VeeWdvSpcmGQB2EgBP/SqkBzuEaNav/GcVnA77iPW3V6LERYpZdIPqwy05R2YsuBu
	 ibiLuNA93u3CS0ZzvczZ0lkuCGlDXevV67Az0NeMlsJlCISO6PcTkzsxkmsN5HizRzuns
	 AItPc78BbA0YotG72+r1gxfvQwvBQ4E7x1E+x/3E4JxWmFlW5Niy3gYvaAO/Jm5ShGAl+
	 EfwztHTgTMr7EvfyF62U60nIQTaBJi3Is3Mnq9SKMtFN16LGVKpmpGGENBtqeMyRO8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475532;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=fdDNVfvPR9fLwFMsy2A0IVO4SHy1YuD73Eb2SFbvFDA=;
	b=g+x/8fGpKfokNrDbR+ltICtoMYKHTYeeI8afEjPO+XS6hGwTbzgKN5VIUDf/SpF6E/o7
	 LwWLPPOgBY25z8wCdOodKARLKoY5pG10I1lu+RrpYa/b1UH5tTKO2HDwZjvxt6TrpAcNh
	 VvoTFB/YaIYTkX5R17IgiMN15OcCcBBy6ZFq6bUc84YEMlOU9FHQ5G2/NdVS4Qz1C5SPU
	 XyZEY+mi9TnarxIw5t5oCRv1JTE5jCC3qaYpv4cCQwS/6IK/uWnW1cmayXCAr3vor0w0n
	 3bu5HqMT7zvdDpo+eins+Apgn4r7cczY5R6IzrPEWzP6SiGYIUR+oj2ud8M4hpphnzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=johnmcgee.net;
	spf=pass smtp.mailfrom=johnmcgee.net;
	dkim=pass header.d=johnmcgee.net header.i=@johnmcgee.net header.a=rsa-sha256 header.s=fm1 header.b=NFwUQ+7m;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YXEYt3QG;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A17606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=johnmcgee.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=johnmcgee.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=johnmcgee.net header.i=@johnmcgee.net header.a=rsa-sha256 header.s=fm1 header.b=NFwUQ+7m;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YXEYt3QG
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 66BC47A0119
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:45:31 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 21:45:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=johnmcgee.net;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm1; t=1797475531; x=
	1797561931; bh=fdDNVfvPR9fLwFMsy2A0IVO4SHy1YuD73Eb2SFbvFDA=; b=N
	FwUQ+7mJgLw93uWD8V3QSZoDSe5YR8OQi5I17+7AHlSCAe0ynfh3PCuD86CFJFcZ
	gkeoLEziAKEYDV4xFh9KQP+iYR66968T4ZapEZdL+22Q5C5VSHfReAk3F/Yds5KK
	lDRC5qCB3QOjTZ8kpW2IEzXptCsmXkAgKGCVVGPhn8aSNd7m6HonMDwi/3jYwvyz
	E/xkaCv5ywx9embAWIizNJi2YAwyQ0h838ngc7elqm9ve7uUaSpGeI01oWFmKMBd
	/LQaRzrV+WjPWrlKPu33AQzQH6pELhfQOxdRt4H6VHLI9YE0bfOH7Wnro//TJGHt
	7W7kt9nIWRjXM8BKAEgRQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797475531; x=1797561931; bh=fdDNVfvPR9fLwFMsy2A0IVO4SHy1
	YuD73Eb2SFbvFDA=; b=YXEYt3QGZus69fspebjiIPIwZotyIYGupFp37rtJCNWz
	0wWNvy2oA8HE9SNxZve70vuBUK8rOSpsH9vk3Q29eFDjV31EcTeFZ7zv3+4Naw9X
	7Vh6o1RyukSU4diIw+lCt/jOoOkTpUsFPee3m1fvYcEzoHZaani6IYKKnitmGK0n
	AD4QxDoxhtJg8mZJLffH8pyzw/PKuJNbxdtJoHB9ixenFsh+5q3HAwrlBzBlDtcM
	jcB2L4lMF/+URIPQ0CVvcNFjzBGfQNchPKlej+ChMNdiGMNWCH2299qNfof7+ILE
	kGyuGMMSyn/xm5GchzCxluLxH45+Nbo/6Lsng2XrlQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=johnmcgee.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797475531; d=johnmcgee.net;
	mf=PGpvaG5Aam9obm1jZ2VlLm5ldD4=;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:h5Xq4ZyFMtcdb5kL4jVSJzFvH4L//Wy1fvOleDmG9wLRlhK
	EtFdeIKWeWLAF23/d/V7wD2lx5siW0JPMk4pbVOizBTx7m402t6cvf6ugPvJFuhp
	vaJoXoVaYhVL5JVb9H4nyUv8GOAbGSXqR0Rm7xvkGTryYtHAYwK8w2RS8Z/z+1Pl
	3CVHiRpMVEwq3xUQpMiymr5/o+OsWur3YB6CZ8e9dM4UT0Wgq+dvtpczawfQo4R2
	nUDcVG2lhkXwXXHRvf4I0iMBrhhZzl7SAdMS/R5vHd6jTUp+yplJksP0uwCfsOmK
	/CkbwjrshAuBpasMiMbRoEiuwB9uRO748CPXtyA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:JH1m07F6ZVh60T+zoI9ktrsAi3gk/GFJWHsMRxwTRvw=:ANkGbCoxagGk+3NWEr5TJJ4ZeicxI9L9AkQXyLq8B3Y=;
X-ME-Sender: <xms:y0wjawCbUjuRdw6rsOGO_y7BofSpzalZMCKJshLJBjlTNYCWBX5oug>
    <xme:y0wja9XS_DjJDlBaTvRvy3wJWlP46lX7JLHS29qxafPJjLzpWFB8TtYWzMV5JvyvR
    PnbG-JW8wEt9As6SGxXOtcIatXCYux6HyL8KGGqxzccuHWxzUall7Q>
X-ME-Proxy-Cause: dmFkZTGHlWJURap2h4EbMCLRJAXlLbpPcdjnmcFRB03nGiU2GfQhhjM0LsF8Dmk2cnJn3t
    4daWjKPpVPMYraoZQfeTiXN8TKoPvihPq9bf2VEXtGEonkMRI/rFiRFDf2UDarKZLWUkbn
    U6sgmxOJsSDFGKP+RUbGBiuUInFgAtGuYsfCMRWCadnP+ldlKvwNV+Pgh+nYS9OxefOuW4
    Z3qzJHBkGOxT7iDMgQZJW6LY70ErQFIlvxwcnU5ATs2+GSZ/NVtNvjoIR9pQUH/u3SkZVx
    jwDTBieQaXygU5iudSQl8LwJ3EhJdKJ1oX0OuJ8860wjW+K64qp368XG5egCDj2svhKZnW
    hwqDkjp4HNJ39jCxGRGzPmpbAYKbOIxV0s1vNq35i6gg+Td3EXXX76lt7G8xS2vbLs6+55
    h/7X0CYy0CmlgGfcJrtitv8qIa+NWDg48vtPLmuviJgorx3693q9tgaR32eMrV5nIE8etp
    pu18JLP4Vi0bCaRHCj5QR2xGm2oyxKj3wd4uPC7SBXngeKMD3B52Wi6erRcOk4W98DgQm0
    Iq50pbwd7vU3Elu0FtWDdAIAQF2IOPo0xmh0bnE5PepdoNCVuxpstzQlTHrZfT01fuoXvj
    a4j/Y0hmq8Kc8BE9TkltcmbueCJ7TS0jagG5Khig2Mo/RxYovmvQCgPhT1pg
X-ME-Proxy: <xmx:y0wja6pABIHtuIdAXXZma8byvUGQGeeWQJKrTdifjn-TEuyrfktC0A>
    <xmx:y0wja2dSwKJ2bVzddX2I-PZ4JEisMRHMOuH16jKks9XgJjB9Eym4YQ>
    <xmx:y0wja5rVIAz4IL7tr33AwE6DvyCP_Hm4bpz40DIwINmX0b-_GGDPIw>
    <xmx:y0wja3GccW5k-ckJ2T9I0BTuQ1zHMRStefwTaKo1RTRwMe1mSa0aNA>
    <xmx:y0wja2yfxlXV9Rpfm935-XddrKgguYt-6WHI3t1OFeVHZf_5e3Smbagv>
Feedback-ID: ib02146cf:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 2DAAA1FC0092; Wed, 16 Dec 2026 21:45:31 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 21:45:10 -0500
From: "John McGee" <john@johnmcgee.net>
To: netdev@vger.kernel.org
Cc: hkallweit1@gmail.com, nic_swsd@realtek.com, jure.rebernik@luxonis.com
Message-Id: <c5326aaf-9e8d-4ca1-ae84-ba0e0a7734a6@app.fastmail.com>
Subject: r8169: RTL8125B RX stalls with carrier up after RxOverflow fix
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hardware: Realtek RTL8125B (XID 641), PCIe add-in card, PCI ID 10ec:8125
Driver:   r8169
Kernel:   7.3.4-300.fc45.x86_64, with upstream commit 9d71a9bfd9cb
          ("r8169: clear RxOverflow before unmasking interrupts")
          backported via stable commit ae0b89abd2a0
Link:     1 Gbps full duplex, carrying an 802.1Q VLAN trunk

Under normal traffic, the adapter intermittently stops delivering RX
packets while carrier remains up. TX counters continue to advance and
RX misses/drops increase. There is no reliable trigger yet. One stall
persisted for nearly five hours until the physical interface was
cycled down/up. A reboot was not required.

Pre-reset register dumps from multiple stalls show the same values:

    IntrMask_8125   = 0x0000002f
    IntrStatus_8125 = 0x00000040
    ChipCmd         = 0x0c

On Dec 16 at 09:57 EST, a watchdog confirmed zero RX packets in two
four-second samples and no gateway replies. It captured the register
state before cycling the physical interface. By 09:58 it recorded
9,738 RX packets over four seconds and successful gateway replies.
No direct register writes were performed.

This resembles the earlier RTL8125B XID 641 report, but that report
captured IntrStatus=0x50 and restored RX by clearing RxOverflow (0x10).
Here, on the patched driver, the pre-reset dumps show only RxFIFOOver
(0x40). These snapshots do not show whether RxOverflow was set at
stall onset or whether RxFIFOOver is a cause or a consequence.

Related discussion:
https://patchew.org/linux/20261101102720.702600-1-jure.rebernik@luxonis.com/

What additional pre-reset diagnostics would help distinguish this from
the RX descriptor exhaustion issue fixed by 9d71a9bfd9cb? I can provide
ethtool register and statistics dumps and kernel logs from the stalls.

John McGee
john@johnmcgee.net
