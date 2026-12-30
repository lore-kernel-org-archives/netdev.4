Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798625779;
	b=ecIBpgz5DcaSVH1XIpCFDU2p+B/lratIZFif1N2WAXaecVBUAJgqSzkQ0Oggnu+Ei2xu
	 JrsIrnYyVaIJ3GlkJVEYHHFoDHcWd3zQyjyhE8I1W4tGX6IyeqrU3cdXbPcnicWHLCqBx
	 aDsuf7vl7fm+r8OAs7hxAeOoefYLiewqOMC5Hp7ZpThq/R44TmnJ51TfEZgosWZdSk6nm
	 NcKo7n1Mz3ar6zucGpmhSP/VVcd+6vtAJGKAEXAFYp48QDoVp7CwPW+VqApUN2JxFX1kT
	 1gtqFeJJOhs9LgxflHcosviNU/74XJDVw3m/oc9+KzLcF//8cidLKk2bTB2ZsuPiLBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kxVDmFX2oAtPK2Q7gmSXOIz92JIu7eGZhty26zcnOcA=;
	b=OTBmHu1yYLe1Mni4nTTFXp1ab/0fj/EBlu8VvEPMvrFF/5jBBA8ThZN1wYRZSkkbPEwO
	 CxYSbOwmCgCwIargtgDRQ9lf7bHo1WORoEI3Ce08vwDVtensCxUWN5iDMci22ejtt6sJ+
	 btKmJ3d4X9U1fU2gAM8qfj1pxD6wU0nAj8GD20rw63vNFoneya269NWQKpk3Th1305oZG
	 34X+IVVGWHAUeG//m1JsGMCb82e7HVdvD/P+ETXmziHc9srmUs0/DikOCUrtTBl94ctDE
	 Wk4qQTH91t92tx+n8L2X+LsuqFRQIbQWhB7HMWrMbLnT+YVkazQvPbeCB4WEpcpyehg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ADzAQ0jv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5726606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5726606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ADzAQ0jv
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dfd7870927so4216197b3a.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:16:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798625778; cv=none;
        d=google.com; s=arc-20260327;
        b=jaMSuIj2yVl9bC7y4ZooWDWD152D7eP2fem7mgFw4k+bDuBJdz3yd+UVsW4sAZy5pz
         rn1aqZyj5ApXoz9Mx5GUYNL2j7UJqp4LCn2fT/xOkMIHrvm6VK0KZoSPw6Kc1bdDIH5w
         ax4AyosdvLjtZ59fRkW7Nv1vaobuhAXr3vD0KuNBD1L/NndUaiWZjCblRSqiPneTpqO6
         3yeIxKzU0ckaU5a9TgT4fL6E5y/ad7RgpdsQh+oNqRe+HKj9wDkXcVV1QuUfcchYzO2s
         BEojum3OFpr4V6gd83rAVMc3l4tNnKaXV3NjOlK9dwCIehB2w9WxIQM0okKavksdibpX
         oLhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kxVDmFX2oAtPK2Q7gmSXOIz92JIu7eGZhty26zcnOcA=;
        fh=3EQm88IaoOaGu2Jj4zr4bB+HlyW1OzZsCg9BmwGUiM0=;
        b=V58qY5a/0YNBdlFZYvrYGjBAR3ZEYBO/Ca67rDRYq+MDtcY20rOGYf8W/eX0R8emZf
         EzFy4ji58+L+kj768bZzWiqUlKo/okWGtVZB0m2z6N9A9YstajSFQ/f3zAHn/SioKCcp
         aGbce18LQM5JLDl0rwC2aiVipF6gjbVD7oy/AF8wNG89s7bcKHf7VfP/2YjZjKO032Fc
         BIMcHbbobeyi73DGbbNLPgwZAGXbl4Dwn9v6yhS5vPza+mxHy0CjOOTRwkwqIsi4ySlb
         nzHfB7BhsmjTCKFHmNR3+poqSLS+VFpPDlGrApeNVqJRELEKL/7LZ7uNMV8E6JEGeC9R
         YMlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798625778; x=1799230578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kxVDmFX2oAtPK2Q7gmSXOIz92JIu7eGZhty26zcnOcA=;
        b=ADzAQ0jvxpjI5AX2lRKeQL8DnSW61NWwDEHNht8SPu7vocs6brkaM8XoCKNOJo0i2y
         EJvrlFV1bBhvRohijqfnXnDRDx+CjeHriO/H9Qe/eqFPOdOmbX39gDRR8stx2VE1C44I
         IRf/MwpiWA8nGAudVDOgRDnr0d/7JZHVUkY5g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625778; x=1799230578;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxVDmFX2oAtPK2Q7gmSXOIz92JIu7eGZhty26zcnOcA=;
        b=X85cKCVAt7ZFMf7sP33knvSRqMIZQy+Hjhs+czqacA+GZsC6L4TOQlfSlZgvakABnp
         1SGOxtjNNzUUOsEG9hmDilZOjg0CVdyVOrWdGb+6nsKCprbzcNVpGY1KIpx6FmhKphAn
         w4HhwmOiuw49t6OevpZhaeUL+I4EXKpRyBkjnz79z4yD7A2NZxLJLmo9PjId+JESbxx9
         n5yK04LcKR5YH1wxlKuHZSCXAglrwFt4vCvP7KwboElKF7p0EXF/zh1JJ6UOYQDI+d5e
         q9NQIq/bjrx02AReEGFjjsRHAOq581gfB15v41V0Qom2v+rxMKPr7+WHrxDWPY3EOG2U
         EEiA==
X-Forwarded-Encrypted: i=1; AL+hErH3T3l/GrSxyhUU8y0r+xJRiey423XFnR/niaCVsDcCgBBSOgovHtjnDCrq6gzKWXHe3lWZbz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmYYMqdMhr5z2amxQMSpiJH0wHdpgcrizqb92L37VIZWCq8WFX
	np5a9jRiJhheWdD2WUVYBdKY+LLjPTC7QVvX9312jlNztGYWVFCLL7x6hXFiEmKzSoKm7gvW7u8
	X8eZ8QI33oWG+xtYLfyjwuCDoAcCmGPNLBE5B7UEY
X-Gm-Gg: AZFdTZdMOKcNg/ih876iwWKNfFM3NxnYuv7kVlrJNt66aGt6ZfWChZUNqtS4Vr4fjgI
	E/rpcVbBzKKVVlHCJCiME042KM5MrecFgB0tnCkF8tuJZ3K2AKGdtl/oGw5hUGK1Mgid7qFhWVa
	2UIqX4IIUc8pq5DkM1LZfvZCx3qqq8EEoTPkKYVEnpyilr7Zvgfy9J3lJToGxK4mgAbTQz/7/Pv
	hnpE/mr44aeRuVZb0j6vCvJxWseW7keiRPgNgdbTWHx5Y5IaGkZ0W3ybqdY5syA0cfRFZyAegNE
	X449hQxcnT8sLP3OZM2y3iOQoj+vqa3+TyBmLXrunrL0s4en5tQ8RgbIQ9QmNkNMBDhjF3yXb+E
	v4FvlTDPmcdFAMBZySnSu2DVEEnWF2lc3wuq+bmeoEWAJeXvGRKYrk1L3bnaVzUeja4L4CT3U2T
	V3oBSTm7QWYJryMsKm8rqcCTsteNqQxqJv7s2LYtg5KnUgl6m+kgp2SsR9bWsy3oNhqsiQMqMsO
	5qzY+bUUd+YtT9ro7+O6g1H/0ho
X-Received: by 2002:a05:6a00:189f:b0:88c:e59e:e168 with SMTP id
 d2e1a72fcca58-8f274e269e9mr21192460b3a.52.1798625777985; Wed, 30 Dec 2026
 02:16:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226055012.2343-3-z2ad0nam@gmail.com> <179859192190.2435140.8018061068078739640@kernel.org>
 <20261230081253.15975-1-z2ad0nam@gmail.com>
In-Reply-To: <20261230081253.15975-1-z2ad0nam@gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Wed, 30 Dec 2026 05:16:05 -0500
X-Gm-Features: Aa3M54rZDcXIRfnufrC49ewEPXtjITC0XYkg07hUnsq17AE3GWZkNHxEQG1Jm9g
Message-ID: <CAM0EoMkJqQizkGPDriTidWGUnVrHoX=wSBhWQ6ZHEsYy4Ass-w@mail.gmail.com>
Subject: Re: [PATCH net v4 2/3] net/sched: act_ct: check the link-layer header
 after defragmentation
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: netdev-bot+sashiko@kernel.org, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, dsahern@kernel.org, idosch@nvidia.com, aconole@ovn.org, 
	echaudron@ovn.org, i.maximets@ovn.org, netdev@vger.kernel.org, 
	dev@openvswitch.org, marcelo.leitner@gmail.com, paulb@nvidia.com, 
	yossiku@nvidia.com, zdi-disclosures@trendmicro.com, aconole@redhat.com, 
	echaudro@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 3:13=E2=80=AFAM Sanghyun Park <z2ad0nam@gmail.com> =
wrote:
>
> The High one here is right, and it is a regression from this patch.
> act_ct on ingress drops every reassembled packet from a device that
> does not set the MAC header. v4 also drops a routed packet when its
> first fragment came from tun and the last one from Ethernet. Both
> worked before, so please don't apply v4.
>
> Jamal, I see two ways to fix this in v5:
>
> 1. Keep patches 2 and 3, but don't drop when the last fragment has no
>    link-layer header. That is the smaller change, but the tun and
>    Ethernet mix is still dropped.
>
> 2. Save the last fragment's link-layer header before reassembly and
>    put it back afterwards. That is about 60 lines instead of patches
>    2 and 3, and the mix works again.
>
> I prefer 2, but I am still testing both. Which would you like?

Agreed with option 2; option 1 still drops valid tun/Ethernet mixed fragmen=
ts.
Essentially, this is the same principle as 1/3 from previous
discussion? i.e use the completing skb's state, not the first
fragment's.

I'm assuming you are factoring in that:
 1. the defrag queue is shared by act_ct, OVS conntrack, the netfilter
PRE_ROUTING defrag hook, etc., and
 2. fragments can arrive on a different hook/device than the first
one.

So by "put it back afterwards", do you mean centrally in the frags
reassembly path for all users (inet_frag_reasm_prepare()/finish),
rather than in tcf_ct_act()?
My concern is making sure it works for  every defrag user and I don't
see how save/restore can be correct anywhere but the frags reassembly
path.

One caveat: it can't just be a memcpy. The first fragment's head may
have less headroom than the completing fragment's L2 header (e.g.
VLAN-tagged completing fragment vs bare first fragment), and the
restore also has to keep mac_header/mac_len/network_header/data and
any hwaccel VLAN metadata coherent.
Also was not clear from what you stated but there is need to handle
MAC_PROTO_NONE/nh_ofs =3D=3D 0 where there is no L2 header to restore. And
if this replaces patches 2 and 3, does it cover the OVS case too?

cheers,
jamal
>
> Thanks,
> Sanghyun
