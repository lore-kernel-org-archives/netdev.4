Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063516;
	b=I5Xl9M6DLNWPeXkEc3chcd9u+0TkJX2NI6xWjEDHXjDL2+vf1QrUxZ9VS5tcoyNPQoBn
	 97duP8hdzcH/W6Gi3Jbs89sRBl1V21YXArzJnl/ndfjLDWwixwYQoXzXTOpYNusyHHtCT
	 xs6lphuWfRBEGl2pK5umEbuDo8o590eOdPyKDJGeKbSoc1R1dS8hdQr0cYfzdvVlps1wc
	 RFbY6/Bi5JFrJv7Hkwwi5knCQOEfF+PEuh60x94GnRfCo9cRmg97O2zS4ayAnqvoTUcN5
	 gtpErV+w9F+RyzKwUFH9LTBfFtJdHZt3O7OlEO5YW1sN4A8sfe0SmZkmc08QzXlwQiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063516;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=V1CPOk4F7lT8+42iWnBkOQlNnmkzlJD97oR83jqwHhA=;
	b=MU9/+82RmAmPeeb8rtggiZ9IdBHRSdmk1oMG2/6khiJe1xI78IAQIobcna7SANP2ghl2
	 A6uLodquSAWzh6KfPgDAh/dpWXt2vNto8cT9rS1vCLguSHggYpvuiiToTTSDkqRZclDgm
	 IVqB77/zTbgd6BDrWj3xDmhdGy2EU206tgSXR6Uu2PMRw9yF5XB3SzjsAcDXZLZqMVYLh
	 BSjFiJLX7WpCrSqPghnuooe/13TOHNbBlBT/uF7J5iRSUsqu6Ls/FSxPTJvUptCiiQT1P
	 yqA5tioF22BOOU/FwjLAEieUnhs6EN8BK1pxOl8rQCH9SaGjwF1NFmxA2Jwa3nKBz2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=iJ0xsmZE;
	arc=none smtp.remote-ip=109.224.244.30
Received: from mail-24430.protonmail.ch (mail-24430.protonmail.ch [109.224.244.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539A6606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 539A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=iJ0xsmZE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797063513; x=1797322713;
	bh=V1CPOk4F7lT8+42iWnBkOQlNnmkzlJD97oR83jqwHhA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=iJ0xsmZEMkN/tJEWQ7EnYMOnE6QZwXyxwc+c/TlJQeeUBF4g8mFYy3c+g+iFranGH
	 e4iWvSts6P3ZnJroVRPhraIKhOJu1oG4APenefMBotlbshrnviP4PqLkOUCi8V6xsh
	 FWq/DbGYgoLJmO2xKPftRcb3Bbv0ALqz3O6yMQ6SyEigvmQz9+sSv3Xn0cQUOF4Ctg
	 sLZQt6hQ8BQcUemol7Rmr6wVeJS1pQnbhKySmgFyxau92OIhUx4Ld31CCGrhQ0MQid
	 UaKwwxYWzmlgNVgjURx6ZwOu0Z29hb78sf0rapqPhmcxGOr7qDqQJuUKUb/kbVmOtS
	 Rug83Ihs+XWpg==
Date: Sat, 12 Dec 2026 08:18:29 +0000
To: Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>, Juergen Gross <jgross@suse.com>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: xen-devel@lists.xenproject.org, netdev@vger.kernel.org, netdev-bot+sinfo@kernel.org
Subject: Re: [RFC PATCH 1/2] xen-netback: bound frontend xdp-headroom and snapshot per-SKB RX headroom
Message-ID: <179706350352.2832411.1599940989058904216@proton.me>
In-Reply-To: <179705559329.2698305.13793904024539925263@proton.me>
References: <179702565712.2219494.5777281738138446436@proton.me> <179705541671.3307.6318156072338782197@kernel.org> <179705559329.2698305.13793904024539925263@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 45519ea20bd965b088ab4f9ebe95da46ffbe7a90
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Correction to my reply above. I checked it against the 7.3.7 source,
and it overstated what was shown. Both commit messages also have
errors.

The userspace harness I mentioned is a standalone model of this code,
not the driver source. It replaces the grant copies with memcpy into
fixed buffers and leaves out checks the driver already has. None of
the out-of-bounds reports it produced can happen in the real driver:
Xen rejects a grant copy that crosses the end of the page with
GNTST_bad_copy_arg, the hash tag length is bounded by the callers,
and the mapping index is hash % size with size <=3D 128.

1/2: the frontend xdp-headroom is not unbounded.
read_xenbus_frontend_xdp() clamps it to XEN_NETIF_MAX_XDP_HEADROOM
(0x7fff), which is still larger than XEN_PAGE_SIZE. What the patch
actually changes is a lower cap, counting the headroom and the XDP
extra slot in xenvif_update_needed_slots() (which ignores both today),
and reading vif->xdp_headroom once per skb instead of several times.

2/2: the tag length and hash_cache_size =3D=3D 0 items are not reachable
from a frontend. The callers bound the length, and the zero case only
happens if an admin changes the module parameter at runtime. The part
that stands is that the hash configuration (alg, flags, key, mapping)
survives a disconnect: xenvif_deinit_hash() only flushes the cache,
and it is skipped when the frontend had no control ring.

Nothing here was triggered on a running Xen system, and no
memory-safety or security impact was demonstrated. Please treat both
patches as untested cleanups. Sorry for the noise.

faycalbaklouti

