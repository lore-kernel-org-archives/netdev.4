Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798653068;
	b=2ljY91kJmxAi32813G0ugwG50MsbOYxqrjHhmi1b6UDeuKZou0sw2M2HmKfW5NQEApBE
	 yFZvmSl5xA6UowX9S1bHwkJvyO2Uf1XReC8w1F+5cBDeTrx8yaxM/kkzxhCGkEHBENUAy
	 KP7zNckQFQMJmnAFQUQKA92l+dtwA165aL9dH+FZ5Vu+V+24OtQcphViWf2Pwzd7SSAq+
	 MybAAnxxnMre3C1CulezfwbC/ykHHXjtCPC8vgluZUkEztaK1t4t5lgaqvsbMzH72+vVX
	 BdN5ugCQ2ErASTt8pk7TejjnfFseHizUDHdUeQYW/R9EU02bzXV3WIYZc8AKnDOIFeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=grImjRXC/bPnNi1Lq8Zhr1bmZpJd0QqLBf1P3Nbkta4=;
	b=T4ZTRoybRAOhnvlVHSLYyi5gop4WCuAqnNIfgpJhFlp1n/aF9a9pQHl/5MFXiI52Hx9P
	 G3WNmgc5uzR/54B2JQBD9aE/S9szZGsVuMZGTaYAylJDjeNvwmJCoFEpO6btuuCwZjNWV
	 Pza1MrWNhwy7f4LjakU1MJQ7Q1WLmad8lRVymO/ZLEJCMhXB4J2go+0B8k9tDBEU+HGsk
	 Hg8ejEeKG9amQCWLg2ICr0DFmhRTosfEQmfD6kikVQv30gaBhkQRjf+Jg/d9a58UZxzcj
	 zMTdGYPve0jpeoLhUcRA4dDGiBhRbQyWHGcUIjYM11O/wYa6mgBFlrcYYphSylJMOEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JwXCv+d/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B436C606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B436C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JwXCv+d/
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f23caebb97so4896926b3a.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:51:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798653067; cv=none;
        d=google.com; s=arc-20260327;
        b=RYlnCGntMRSEVjTqD7CvuI/Re6Nkl5sqjWfqQ1qeJ9uoTE+EZ2HIybiqkCyygjCRnv
         LaRb9j2HOe8pF73+JCE+NidMoiCd8UP+im4G35yJP6TVvhGmT8J/2JJoOq7NNHz3vbXa
         dPvePZ6IsS98+QrnhK0m/SHVk4huZlEYJ04YMz1NSr9SAs7Igz/5e5o/jQ5NbDnZ4+S0
         IYWfELMMBwqBEzndhdoL013ZJdTE5B8+yhl50Id+oKxtOpLEQazBzhvInvgRlx0UouYN
         nGuegdoyVyH1VHAT1JoSMiahQKuVPUJeCpAC9aE/Z4F0Zb0bb/SuDHbi1j47RUvN7UPD
         1Zmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=grImjRXC/bPnNi1Lq8Zhr1bmZpJd0QqLBf1P3Nbkta4=;
        fh=RDCrWvS/rhPCJOYwzH5Lc15GQt7BUG2kB9TJzaDzwX0=;
        b=lvmX8seLo/kohqOcqnZ0SvcbbHuycGhjrNS3y0LdF5QVtZW0P9k9uRAsKIMgdDJdc3
         qAXlD5zlYGua7jC5CuYjSOFBObNa0LbOkoaTcNtS7qTl+1ieDFSh0GFsiQppGGlwmSvR
         1WoxQ9RfM+cmxAg9llugZ8d0HFcg/8S7OhF5ldUdC4mKwKEqYiSHdijDDwvJeE/wkxVo
         LAQiZefEbPnKQ8edAADuzt49VmDqea08BvPyvzDZYRIVLuKStUBtW8HveHecHp/SOd4k
         GqGDc1CGKymeX8ru/vo2wirEhXHsfVGAhfWkjcy8gc30LlbBkqHk9nDzbWzdqbeSh1Lw
         9gKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653067; x=1799257867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=grImjRXC/bPnNi1Lq8Zhr1bmZpJd0QqLBf1P3Nbkta4=;
        b=JwXCv+d/iDEebn9ooNRf48tpUqZa1G2XzxhR14JENaaugxaMly1Zl+gDxelpx8Tt/w
         BVpsKrKM7jGS277s769zRRLWPioEc+ju5BfZrJhpNQOIhukiuKynRtxb5oPKCLyk7hAr
         CWUFkSaF12YPQjnon3/1dXPqcWqNqzpr23UUlbuY6wrxHr7mAsPIGW+jV50XPMlBy+CJ
         JnDoJkt9wArGHcwboPwT8eSuMGQAL3/v7ADZ47Vj8f4kSeJTiQ04oF2mvFv310DTEG4b
         YfPbNY/FaPRbyX5jGBPjBxviqs1SpLqyzvXRZGeetJ0tFO2lt6mQVE51iHYGhFI2wSrS
         iWCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653067; x=1799257867;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=grImjRXC/bPnNi1Lq8Zhr1bmZpJd0QqLBf1P3Nbkta4=;
        b=JXytn0eXoeC+BT8uocstBkr7jX9EDHNT5HsAwZud8Afw2lT9RFY+7uvLk3yQcl6aRK
         h3oUT+ontPyWqnvffkIuawkcFpTwQPqziXIB0RTem0j0iuVdqLuQlYzajQnp4ix14JHR
         KbADqzWYdL213HfTWuXduVCmrGxah8PTtIGCQYIhAgGIqeRhIkMYYKTFpGQ0X7tmX7Bm
         F0GL7dBzlpYes+U7c82aBxcdszmdYWdujTvCMj6VbFwhxhg+y8C2hcHt7HWg1xLNQLoo
         nUYatj9da7sElquEU9LMASD57fJZVgycRvmfDDpqagEHlK2vuBIzWaC0DJmdN53R2TKg
         Vo6g==
X-Forwarded-Encrypted: i=1; AL+hErHtogJk5bkOJuxZ8ZcUhaSc6LpUlT7xQf2i9XVLlipN3Z8TugC+PnXrbZHcjfp3q8nAdjfRaNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGv27KjLXVjHu/2ksrDXAZAfzM3I6fJN1trHc667d/Lw4oWRS/
	a8nfKbPFxmV63DR0ghKeS5zFRNS4AGRBHEOzpq4ws2TrNvMC1S2act4d2SGtXac54c06kCYwcxa
	N+WOUJlOBzz5GBqSvJHwLMpl87+q6T3s=
X-Gm-Gg: AZFdTZcAvKVIs8xS4EmDZ4fS9sWMPZiUcLIDlq0adggbo+E9R1LnjeNDHI+wFvR3MSh
	1O9f+yEOY55TxAM8C+xKj4GGiavWI39qLZC5afDyzcMNjk3NzBWVN9jlpWcvKGzIPJ2Rg+obIsc
	Xfeu0Fhi1olDQb322k5wi2Bm/UPmCasLo2oHvZWbhpzvDnkiXkrJNG2TYoVJCQTt74GNjhVo/q1
	BGqK9LjyVIiVsvziT9AVu1vTbQmcRWBJqsY7d2NeQew03r2WZResoTYhaznFcLo+38Eb73lg9So
	ukahj5S/uPKljFTKwi97FaAlTfkEO/2pgSvBCCBw+uw5sAuDIgku/YKk7iSsPOmPIWwkKPQ4RuX
	ori8QLPNWq3QILfM0eODPs877HxTTFW06FBE9VQHpIcxozSs7MkaH5w7IMkjUoKQDhkVbO1rX2r
	/2xrPcd7k/xYFRW+X/HOOxg6Tr6mZGorBZljjlLXz5avft25Cr1HgU2SeLig==
X-Received: by 2002:a05:6a00:800b:b0:89e:9084:b02c with SMTP id
 d2e1a72fcca58-8f274e38ea8mr20454131b3a.48.1798653067009; Wed, 30 Dec 2026
 09:51:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221180749.3849350-1-zhenwenliang@google.com> <willemb.2ffe834fe93cc@google.com>
In-Reply-To: <willemb.2ffe834fe93cc@google.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 30 Dec 2026 12:50:55 -0500
X-Gm-Features: Aa3M54pH3gjDoXpzkSdHOTX46N9IkqrG907Vh2oUwsDY7nd0NEtT-pl3J_aAD9A
Message-ID: <CADvbK_eSB22dYv0bKJsp2kRN_K2PcVGt-5Dg7xcQgC0EVOY99g@mail.gmail.com>
Subject: Re: [PATCH net] sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()
To: Willem de Bruijn <willemb@google.com>
Cc: Zhenwen Liang <zhenwenliang@google.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Warren Briggs <wbriggs@cellusys.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 10:25=E2=80=AFAM Willem de Bruijn <willemb@google.c=
om> wrote:
>
> Zhenwen Liang wrote:
> > sctp_assoc_update() copies peer.auth_capable from the restarting peer
> > before anything that can fail, but sets up the association key last.
> > If sctp_auth_asoc_init_active_key() then fails, the association claims
> > AUTH without an shkey, and the ABORT that sctp_sf_do_assoc_update()
> > sends for the failure calls sctp_auth_shkey_hold(NULL) in softirq.
> >
> > Set auth_capable only together with the key and clear it on failure.
> >
> > Reproduced on next-20261210: a peer restart with AUTH (ABORT in its
> > chunk list) and failslab on the key allocation give a NULL dereference
> > and panic on the first attempt. With this patch and KASAN, three
> > injected failures, the teardown and a new association are clean.
> >
> > The problem was found, and this patch prepared, with the help of a
> > formal analysis tool we are developing that uses AI assistance; I have
> > reviewed the analysis and the patch.
> >
> > Fixes: 5ee8aa689780 ("sctp: handle errors when updating asoc")
> > Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
>
> Please respond to or revise based on the Sashiko findings.
>

Acked-by: Xin Long <lucien.xin@gmail.com>
