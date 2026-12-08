Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697934;
	b=vfAsRCJc5OMDXiYC4Jf0NBhjgW1a8Scs/LpkE9ZX6d8kH/OSdjfTMIQA8IjuafKX4sci
	 Uf8htGvVExYhTiwUC92u1QwvqnzsEHxMaPGZvLyYxrSUVpLPWlP3eierICeavV9Z1fgo4
	 ZELSxKB/VoKRHNQ9XyXkPZk6h+Le7UcUYbghKyfnxunc6Z74ZzuuAUWU50fhd/lf/yn+W
	 cUAnV7CzDkSWR4UTqmVPGuAzcKIsp/23Ly3EbOuglL+2acT4DtmyOQW+NZb6br7LUEFBo
	 6Lu6jBW7yGrpiBRHp39hGHK1STPnjJy4NyWm9Ic6QktSWHgFH4hUrU2PRPeLNC9pprA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LIlksM7B352IZe2brr/m3bg3V9Ht1lChdvBUOWoa3SY=;
	b=3FAcXyJl1grNdMVfDNtbgYEo/9Wvh+hr1gb92Y48sPVCyCESOELexp0DS7lfgSaiXlDm
	 6IbGCd7xsP9fiKoJLNTvsufzZonSecxG1sn5W5g4wtgO4s8TF4wqlDWbuxayNW6xapVQD
	 R/ywSqoX1BkfYhYVawMXj39oWJLRe2ovr+DrakyhAI/xQLDCpYqf6YfrTqrpkHEyiVgdq
	 Px5OlAmFCjRJm/LB24fFUmSMJICHdPlMY7+rgEjIDD9pfnUieQFA4KOp9LoEjZXT1d0YL
	 s+438NMMVokt5yPx/8WJdcnOFQTbR7sv8iLk9/XSA9aiKqNggw9YmxlgEFUYNtbcNTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g+i84qP1;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D604D606A333
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D604D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g+i84qP1
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495c71055bso73905385a.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 18:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796697933; x=1797302733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :references:mime-version:in-reply-to:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LIlksM7B352IZe2brr/m3bg3V9Ht1lChdvBUOWoa3SY=;
        b=g+i84qP1IzkBNifL8s3fwzjXJoL8BAUM0/AiuF94hxug/gPsvl1L62/v6s6fAgMxw6
         DDVLkDOcm4sR0hABJYMQSBhSRE0akYgozNP4L4ZgluU+MVIqdQH5H7Ebqe0fbc66gAIh
         iJzM8aaSbHDQX0aDqT2dtLCe1vpmgMXpydQPoYOj2qooZ/1mdHPSXnX770HYEWhPKj5v
         ubcPMyXLv2t35vjS11sF9AgY6twTYXbfhz5V5yidjiFsFzfA9/jB19fcMhmqBx9Vq4ha
         cyy4FB7HcMepseMdrpORdmi+LRJHGi9bxlD7bfkaTNaVScMvTPPAvrI60BpsEwpcTaQq
         QrZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697933; x=1797302733;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :references:mime-version:in-reply-to:date:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LIlksM7B352IZe2brr/m3bg3V9Ht1lChdvBUOWoa3SY=;
        b=wEkuYiQy+nmqpqNC+ofQUUfpyZjXLoiYS/eqn+kgnkfTiEK1EQy5RQoNuUFjP50dMW
         2lPpEHVD26ROoDbbPAe0Vr5UlUgwkxjyNhMvgpVLKl5r+Lg/LPjaMxImbf3ZY3Z9q1p9
         KWa3hCmQx8zjJNg0ceypTNB621KkNWd4pNNFVIkyoqzxGXMF0enj2raKsSe1KNxV9GgS
         B4anrEvVw57tq5EPbET01dFTlV4KmAt1MGm8hdf2PwgSgbVHrQVmX658VZWK9HKFkARa
         UdWUB01T1gnBNgWOgPq4osl8l51ybzY3HtLZtLCyxhs7JUUEadxetH36MqN7S14FTfiF
         YFRA==
X-Forwarded-Encrypted: i=1; AL+hErHFIf56Qn+u2m1yI1Zwbps9886BTCFv+oxOxPnxxOiXFrPBYo/qXsmDAjB21U7mLvwP2I30lGw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+foBPobT2rvgblhm18hCQIiGmtkuZkNFxPfp/CqdLaYVIXwblp
	Icd4foCpcN9j2CIfT29JkuuqRBqgpuqIV/5YR7WAAZFN+UmLTeuqoAVT4Jl8KXWz8qU7V5n/5a7
	n45jU+FMSeQ==
X-Received: from qkbbi35.prod.google.com ([2002:a05:620a:31a3:b0:93f:1d5e:b3c9])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:319e:b0:949:5e26:e927
 with SMTP id af79cd13be357-94a82e1b9e1mr1950976585a.73.1796697932594; Mon, 07
 Dec 2026 18:45:32 -0800 (PST)
Date: Mon, 07 Dec 2026 21:45:31 -0500
In-Reply-To: <401a65e5-d994-4869-9b70-0bed9627e289@6wind.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201040014.10868-1-qingfang.deng@linux.dev> <401a65e5-d994-4869-9b70-0bed9627e289@6wind.com>
Message-ID: <willemb.2654f107d32ec@google.com>
Subject: Re: [PATCH net-next] pppoe: make the session ID byte order explicit
 in procfs
From: Willem de Bruijn <willemb@google.com>
To: Nicolas Dichtel <nicolas.dichtel@6wind.com>, Qingfang Deng <qingfang.deng@linux.dev>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Eric Woudstra <ericwouds@gmail.com>, 
	Asim Viladi Oglu Manizada <manizada@pm.me>, Felix Fietkau <nbd@nbd.name>, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Nicolas Dichtel wrote:
> Le 01/12/2026 =C3=A0 05:00, Qingfang Deng a =C3=A9crit=C2=A0:> /proc/net/=
pppoe prints the
> network-order session ID as a native-endian
> > integer. A session ID of 0x1234 therefore appears as 00003412 on
> > little-endian hosts and 00001234 on big-endian hosts.
> >=20
> > Explicitly cast the ID to u16 to document this ABI, so a static analysi=
s
> > tool won't trip on it. Converting it to host byte order would change
> > what little-endian userspace reads.
>=20
> Which tool, and what does it report? If sparse warns on the current code,=
 please
> quote the warning in the commit log. Otherwise this looks like a pure cle=
anup.
>
> Nit: the cast does not make the byte order explicit, it documents that no
> conversion is done. Something like "pppoe: document the raw session ID in
> procfs" may be more accurate.

+1 on both.

This same procfs behavior exists in many protocols, including tcp and udp.
All without this explicit cast.

If a real, common, analysis tool trips on this, we can revisit.

pw-bot: cr
