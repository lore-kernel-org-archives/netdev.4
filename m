Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798369320;
	b=HD3aGSq4AopUyVrtcTdWdeMlIah/6RMqH9uDmCkDERLyGgh7T2uTitJ0+DQ011nPvVyo
	 kVIeUD/2qZMZQ5d3UsM/SapkDyNI1mhWHxWSwpdA9ukrtxKt3T5/NnoF4b7ufyovw598s
	 tMJJNx3dRaldZY77VXBTmLiyU4+9BTNQmf4fpL1a7R+RZCuwpZQS/WcjFCbzEQdlHw3yj
	 tB+D8OHnJaxmqGTIEDwuc4LZoMRiu5LeFhjpKK4d87WcopcVVeqeAMn8APIDnmoBf8hIb
	 /2ZfNo4NE2yUVrsAo3P+M6nsStGnwxwCAcLlKKX9NSPFQLehtc5oxaJKo7rcnh31Zcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ulDvZcOtew6/+8IzVYXYqUMcScO+ZGoeZZKSciXYNNg=;
	b=kuj47rZm+KmZgMrJ2o5EYfFfbnd+W8encL5sNPjqLr8vYjzG93/StB2wszLmaxXH+Owm
	 3ZTNdYa19sNKf2HxnLOJFxkez1+g6EGLMoUZcACvwtnqjhDBTM2EW4/48Io5dntVxoLAB
	 IBvH1sPVTUMduWt6QqBOPkF8cOeXfmW8znHE0e4WowxOaJAmuxrr2sWdiCnwn3GUvQBKg
	 VlOkeQTHtbFMEW6uHOASiEmBj5y2jEAgOrcAWmRLFABuBKL4YitCwWbB+gyhH8CKPLDCm
	 M3JP8HdmpQnSfLkP57xMw9UFuMIQthE4h37K1ZUT+TwiR8PnseGwmPj4+e+XuC80Gng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suvoz.es;
	spf=pass smtp.mailfrom=suvoz.es;
	dkim=pass header.d=suvoz.es header.i=@suvoz.es header.a=rsa-sha256 header.s=google header.b=L07xWHtQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F942606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 11:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F942606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suvoz.es
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suvoz.es
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suvoz.es header.i=@suvoz.es header.a=rsa-sha256 header.s=google header.b=L07xWHtQ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c59da68672dso703848666b.3
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:01:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798369317; cv=none;
        d=google.com; s=arc-20260327;
        b=ZyNNUokK9ZZ2i9W6IoQmfnfiqQXvz8yOFrWcwNwYlY9J7cHrCO+IIMInIBjPud94eB
         8p7POLC6b0TZsDkXuWQ6nKDDhQYggrs0uqwTtcNt2m03i+bNFl7atA7WdoeKJaTDTYnH
         j8zpqsPuGkhqFUip7StcCtOXQsV+++CKPyq8s/9SlDrej5ch43LnBRY74dr6e/rk47Z7
         InYS02tVB/Vb09/6sItVj6Rg3KJPCAQ9OP30gWoq8gvmIBrF9QDVHPXSBhlKT2y5azZJ
         kTO60JXbME78tiVTF0dqBmp6dgAuCMRT7RgoMVwxHvbDGUITcFihEhu8Ms2W4zFSeqNF
         zluQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ulDvZcOtew6/+8IzVYXYqUMcScO+ZGoeZZKSciXYNNg=;
        fh=JmqGtuyNBX/U7qpPRewJVX4a5h9EE6sMNkzMCv3pUOc=;
        b=iAJVFVZJaJMnx+V+5dC6sdp65NzY+GyLmtbp7ZKCkL5cc+oLf2U3KqM1fXGdnqdVMW
         SEk56U6LWJkUnQ+nSbWVl/VePjFDF49tq9PFo5j6dfM1rexMZwDnbkQinZDnPuikMBLV
         GsQhlf6CQN42VtPupRJC6OkUaseZ7tNr/8nGIaf4hg/q8IFoeRm+OkoZvYpjHzUMaeMB
         QM5DJLiTmBrYC3emDFDLzhA55n5kAF1mjS+Kp/y72cyooLeKl60XsBdsGGSDSXZE7O2/
         gDy0pYMPjCOx6y56vRdSHJeKimm8OUVAVxKO1jiZe4k6j9FAnHhr4IxC/w34xJDGsBF6
         HlfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suvoz.es; s=google; t=1798369317; x=1798974117; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ulDvZcOtew6/+8IzVYXYqUMcScO+ZGoeZZKSciXYNNg=;
        b=L07xWHtQQXQlBsCC0GD5/TJ/+WcY8VNQLolz5IheYm+I2tR7ts/vv3b9g6sKT5RcXZ
         qfEf8m9pRI7eOU8lPVhZd9nIjUZJzUpMTap6POzqlE/el9NYkw5RAvK+1xxiKb53j0zl
         vaxA7Xwq9h6g32GllqYsYb8DULaz65RhJ/v0XmWfgN7JsxSTa09qnjEKqyTcwoc8N004
         gaB1OHhdmHsqM8F7r0kZjC5oWqDNmlKIWyuwsGoaB4uJ0JUOoLoowbCXA9o/J+pzEE00
         RPB03HHbPD+k7PYAqyMDEIAaAxK/Uf7Kbsl/L60TLyUUuLyNh9vB5dyY9uh6k3apkL9Q
         hyaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798369317; x=1798974117;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ulDvZcOtew6/+8IzVYXYqUMcScO+ZGoeZZKSciXYNNg=;
        b=L7rp3uwHBMSzs0RGRnJT041A/hqF2OSIVB9VLV89N7ZJ7/YxrjFJQMflIqjmVVadyM
         2oJRSjmR9YIAy1HLD6klsyedLAO0M45zDESCJRR5dgfgxHewFmxFgUW02RcOyQEimb6d
         RIx/tSCzIKRRF5+RtUFbk6n6kGgvxSYHck5VZ91IKXhOj0MPh3gC1++R160djj0Ag9MD
         Y/IP+gzlJUYDRfhgIYi2wOqC3oVoRV5/3B1Q57pDIfvQN0Yus3xmIHP73mQaTO4r8tQy
         zgD44ULbvbQogu6Zhg7zNvDM1cwRReZe4e8UFSht/AaY6+hcgZRO+g6pEsVk7/3une3D
         mqDg==
X-Gm-Message-State: AB4q+uEtqLU52AFcDc6BvAS+o635HuY0xhCI3b4Qh+5weAHPRsjUoxKx
	Roeyk3dt2tiKjJ3P8S4WjZnsbDfOQin4j3Qdqyhvb4VbpLaEXDpEQYSDGvpmckw77ufa6W573/n
	C9OI499vFrHkkxkkXr1ep+h2YoWBob77BIOZfGuXJFlsgTxAW6JtJ5A==
X-Gm-Gg: AZFdTZelpspO4iRFvzkmd38Xr0ylhG88e2NGp0hogOlgVw3smo+7W8mRPcS34JeiAM0
	cQKqfIXCCWJolOfaAvHgpLGnpDdIbsC0GjhSwKJc70Zl1aWvrgQ5rlioWiuuVW4inUpUsxfr9xD
	Hye92/jJme8rkMz/r/ij/FSc1nsglr4dZ5r2CPkHQDhX3j3ApK9wnRQ1L41lbnT+hwveeSuIY61
	nOG/BamoMw/cQkwMw8OE3uWmFKZYBtUoQ/KgO1W2d2dY2K8oZIXuDh/nCuB5uOPcd0Vs8++szzQ
	LGMfzs5NIX87hkWeY+9JB5mE1eBUPVSZiP4cLDOO0D9HFEG924Zx/uMwwSHZjg+jpNKAcx7ZvSr
	9b/Ct3NNFV2+vsDlFnpw91IAA9l07xS0JYvJXDnHhidZenWE0ZXGxls3KspXggwpQEc+ktZpVzC
	pGXt3luxAe5w5kXdOgoK47F268Xc4gJuWzvKFXAS6OPPKXmwM1NwsfvWH68f3zFvL5hm0+Y98yp
	sk=
X-Received: by 2002:a17:907:7d11:b0:c56:85eb:d225 with SMTP id
 a640c23a62f3a-c59ea96006cmr971731866b.49.1798369317511; Sun, 27 Dec 2026
 03:01:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Carlos_Bienvenido_Garc=C3=ADa_D=C3=ADaz?= <cbgarcia@suvoz.es>
Date: Sun, 27 Dec 2026 12:01:46 +0100
X-Gm-Features: Aa3M54rS9-XteyNwlb1RB56ifaVBqQ-oY1yAkIoLo7U9Fgcfd4jjpw32LSKNGhM
Message-ID: <CAE4qBq0=XaGQVEyVHx1Yr0pMfSATa6UFoUpUnpH3sqJxhzSpYw@mail.gmail.com>
Subject: [REPORT] bnx2: BCM5709 hardware TSO causes heavy TX loss on 7.0
 kernel, OK on 6.8
To: netdev@vger.kernel.org
Cc: rmody@marvell.com, GR-Linux-NIC-Dev@marvell.com
Content-Type: text/plain; charset="UTF-8"

Hi,

(Resend as plain text. The first copy was rejected by netdev for
containing an HTML part. Apologies to the maintainers for the
duplicate.)

On a 7.0-based kernel, hardware TSO on a BCM5709 (bnx2) almost
stops bulk TCP transmit. The same machine works fine on 6.8. The
receive path is not affected. Turning off TSO alone (GSO still on)
fixes it.

Note: this is the Proxmox VE kernel 7.0.14-36-pve (Ubuntu-based),
not a mainline build. I have not tested mainline yet, and can do so
if that helps.

Hardware / software
HP ProLiant DL380 G7, onboard BCM5709 [14e4:1639] rev 20
firmware: bc 5.2.3 NCSI 2.0.12
good: 6.8.12-43-pve bad: 7.0.14-36-pve
1 Gbit, MTU 1500, NIC enslaved to a Linux bridge
offloads (default): tso on, gso on, tx-checksumming on, sg on

Test: 500 MB TCP stream (dd | nc) to another host on the same
switch, fresh connection each time, ss -tni sampled after 4 s:

tso on, gso on : cwnd 1, 164 KB sent, 72 KB retrans (~44%)
tso off, gso on : cwnd 218, 244 MB sent, 0.02% retrans
tso off, gso off: cwnd 87, 209 MB sent, 0.4% retrans
RX (6.8 host -> this host): 470 MB, 0 retrans

Observations
- On a tcpdump of the egress port, when two segments go out back
to back, the peer SACKs the second one but never gets the first.
The fast retransmit that follows is lost as well. Only the RTO
retransmit, about 200 ms later, gets through.
- The ethtool -S tx packet counters match what tcpdump sees leaving.
The qdisc shows 0 drops, so the frames are handed to the hardware
and then arrive corrupt or not at all.
- ICMP shows no loss at any size up to 1472 bytes with DF set.
- In production this hung an NFSv3-over-TCP mount during a large
write: the socket was stuck at cwnd 1 with 321 MB retransmitted
out of 1.58 GB sent. Switching TSO off did not recover that
socket; only new connections behaved differently.

Workaround: "ethtool -K <dev> tso off". With it, the same 7.0 kernel
does 454 MB in 4 s with 0.06% retransmits. A 30 GB vzdump to NFS
completed at ~200 MB/s read with 0.04% retransmits.

I have not yet tested tx-checksumming off on its own, and I have not
captured on the receiver side to see whether the lost frames arrive
with a bad checksum. I can do either, bisect between 6.8 and 7.0 or
test patches. Captures and full ethtool -S output are available on
request.

Thanks,
Carlos Garcia
