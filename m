Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758079;
	b=gJa1zYQXpFqZWJoS4VtuXWmnbiTbeHnd5dQOdPTtnO1grHLXjhZXV3191sCN2wFAePA6
	 gmJq32xJclm4pK4aUPLXf69OuY4EPytQW/1dAklD76tQupRGGjhPHiz3w6wW94MMcPwZH
	 /seG4+TgkOohtsgYsHrIXcQwkFiyrU8EqrwRd/rJ2oJpQRSzy0nb0zwaisAEoZsC65gBZ
	 5zCSSn93+JF1nhNJEM0eUIsTaTDrnndNLrqhdfkNDEXsaqj/eI+sElj7keoTUpaUiH5vx
	 TlAu2dmEvaZY/cF8FCo5j0gF6cnviHwOzY3WJGY9EFaPlPMsqTw8YnAbEZHCSZ66CYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+XWawrtxRxwgv05+LXBjtmkwgftHOKjWTA7+2fww0Mo=;
	b=owshx9ik2vb3QX48Pz90T+5wIAY4YZ9gjvZEBbicnqhyFcLBi2fYi/vzg7hwGgEa/44n
	 q33qtAcIM7yFLLcy10zruID9GN77DC7Xs2KmNrvU+zG+kf4LCPxTtjC1Iw2MAgH24HwR8
	 +JFIa40EM43mkGNVV0cBd2Mr8OCSGS5pgiJgR4pfbstdpiTjvNmfgFsJFKMD54M58fnMM
	 iHHPHfj28cu+/SN3yg3kHGoLxr2Zjff1KDKofMS5Jph9p8b4shjuGtiUc3G5R2YnHX1Ec
	 7QY1N+05Wwraz70mblZekKn+KFcy7INyB3r4V0V5rgJC6VS1dhPFV8VGT7V+fIK0XWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ygp61Ywp;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59E1606A333
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 19:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59E1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ygp61Ywp
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ba5fccc4aso2504211cf.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 11:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796758077; x=1797362877; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+XWawrtxRxwgv05+LXBjtmkwgftHOKjWTA7+2fww0Mo=;
        b=Ygp61YwppvIDPAXRTqdnT1Oghp5POLzCP4L+fPNa4hxiQOblWP18MJnPzqBgTHjRE1
         cGJKOagWPT9smMG9za9tYscbMrkfX3C2ND8dnpwOTZUegIt7Kzhhlf7AOKXNii9ixIJx
         x1iGtz+yCKyGhOPUjYIzzfVdjW0PjjrFYV8ghMjdMLcXMNCw7QXin3JPHK3oOsMJwGRY
         e732G5DfcJ183WuF6yL2opdqVCj6bst8bVVoJVRtRFtW9BLH7BiX6iRFPOLIUxidtNIk
         POtBN2OGY+cFzwZwgzZCekEMhGm731bt46PON++W5GUQQItYcKxxgvBcPyhb+O33LwX0
         y32w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758077; x=1797362877;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+XWawrtxRxwgv05+LXBjtmkwgftHOKjWTA7+2fww0Mo=;
        b=DNMBk16VTbxTVfCe7oMOVqkQSlaNyUrTPwCplPzvCBRbYfbkrucBEHVe8pePyC2NuD
         H9FKsV6lTcGro/PaIsxI5qWm48dmDmMTTGlVGuHZXPHp6oil82uXpSDBLND1xwOYnOxK
         beu6CHaMz2tM3BDVxvlxSgSrHpKrfrpZXQt+EzNbvqJKBcG/gclwZ868WmF+xUO5LuBb
         OrGK+j/X9h7IkLLShXjfXP53FmjLRYbjOPJ+maoIGOUGmdrtpAdXyfLhilv4SyGBMICs
         bkVXfqqvpHDxM03hjXpuJxjw8TZMnOAwqPG2CouYFk2Kz3b3GwCBNo7mDUjtLbPWV63t
         yN2A==
X-Forwarded-Encrypted: i=1; AL+hErFiN2emasBXfmvAFibevT+XWI60b+Pd8hkdAult0wqHbhnGQSK+B68fr+flvFKWtmoaDdRDuJI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LF6rkk0XG765PIvVpV72SH9Y9KQ4LDhMdc2TVarZewaa9HP9I
	yb9ZHwr2AM2gukiF6rxkR/Mp4wpAlLSq9jVGAy/Kk1vt58CkssAmlCKIEyes1vlMbNTHE9td/XR
	H+SUNn0kcVQ==
X-Received: from qtbl1-n1.prod.google.com ([2002:a05:622b:81:10b0:53c:eb57:5678])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:114f:b0:535:a5f7:d588
 with SMTP id d75a77b69052e-55e7da918eemr735601cf.66.1796758077446; Tue, 08
 Dec 2026 11:27:57 -0800 (PST)
Date: Tue, 08 Dec 2026 14:27:56 -0500
In-Reply-To: <20261208151932.2667279-1-tmenninger@everpuredata.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208144734.GA1087364@shredder> <20261208151932.2667279-1-tmenninger@everpuredata.com>
Message-ID: <willemb.22d3f02dc0ed1@google.com>
Subject: Re: [PATCH v2 1/3] ipv6: Use the selected nexthop for source address selection
From: Willem de Bruijn <willemb@google.com>
To: Tim Menninger <tmenninger@everpuredata.com>, idosch@nvidia.com
Cc: leon@kernel.org, jgg@ziepe.ca, bharat@chelsio.com, dsahern@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, shuah@kernel.org, slingappa@everpuredata.com, 
	rpatil@everpuredata.com, linux-rdma@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Tim Menninger wrote:
> Hi Ido,
> 
> > I have a patchset that solves related problems with nexthop objects and
> > it can solve this problem as a follow-up. My preference would be for you
> > to send the RDMA patch to the RDMA tree - unless the RDMA maintainers
> > prefer to wait - while I solve these problems in net-next (these aren't
> > regressions, always broken).
> 
> That sounds good. I'll drop this patch and the selftest, and send v3
> with only the RDMA patch, pointing at this message for the IPv6 part.
> The selftest in 2/3 is yours to take if it's useful for the follow-up.

And please clearly include the target tree on that series
