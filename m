Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796708964;
	b=JTGAkoWtd1ytMxiVKovNkIBTLTxGRReDR+KsEt/CHvUg+awPFw5P7iOQWBlDguP1Ryzh
	 2iEOMHb8uM4TsXJLott2l9n03edr1fHWpdBzCCOeytf6LBcH66JWyMuRVlM6nJaa1Y0dR
	 MUzeA9UglY9pw+R+guRNl5mgpeC2Ool58ZxIuenPK8VwADwaPjCzfUJuL4ttAFRASy4dF
	 kJ8X/9s0+zPQcSU09t877JrmxzHn1dUPHqznQBOkLhTXky01d+aTHhBHMEsOrQBGqLg21
	 4XXGDugyPaIAG93Sx7lkcf5n1MYCM6BZVoriCrqU0v71A+dbyyjykDzYWogdDDzXbfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=HxXAG9Hhqw2G2fltVNn5kUYt32uEnjRDEQ5pdvpkE7Q=;
	b=y37ejFeohAeaLHXMQiqmDNYSVDBt97tp1aJOpcCtYXAYFCVIwCPmizvbA7Jl7qIjp6zG
	 IH+TtAAJwztXIzFFXDCQ6DPqBepxxOCparTuf8deS0MQQEGcDQ4iVRNz3jol9YfXgQ1e7
	 KQ+URVfrEMeeIyvgoGJr7P54sK8VgJ/WvqLoETFglYfrwFlPlTSTpK+rKu4gDl942Ws/F
	 wwHlWpCyR5DrRa0T/4njh8jAIIZj5Fzl7DpDkPIUBimQIB1FGbYs54AvrySK2/ex9TZ6K
	 rUIykxZOm9V572tCVTNCDUn6JplrE1Z5lWEtFf8z+cXlReHMa5ca32g4k4TI4PJemHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOerZsNu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.75
Received: from mail-lr2-f11.google.com (mail-lr2-f11.google.com [74.125.230.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BE0606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 05:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOerZsNu
Received: by mail-lr2-f11.google.com with SMTP id 38308e7fff4ca-3b03a8807b1so2204001fa.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 21:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796708962; cv=none;
        d=google.com; s=arc-20260327;
        b=c5MzNdKc8GOErZS7QNSKt5mT8cssv35qL77FxfsY5GktsyRJshMLcbTa9cveEgd98h
         uTuGehmK5MomLJza+SAkDvJLXcm1cNFF7yv3wkqG6JaTqT2fP6gZP4bKDbzpOMbvmh7s
         Bhj4lyHwvFsui7MjTE98cITVqifwnlE//a3FqdDNunsE3lMtBtm2DC2A6xMnBSilUUjA
         89TGVmiJIrtolu2QjhuIkOjoyv7dvEFTvrBB5i5wMx37sY73JYieKTI9BC0IZ0muhd8p
         DxKh7xdaVv94VGscE76c66yP52d5vwaq169MEokY3HhqqdOjRzkH9e4CHz1cQd0QbYYA
         JQ9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HxXAG9Hhqw2G2fltVNn5kUYt32uEnjRDEQ5pdvpkE7Q=;
        fh=WlOREl7PiNR0Xe7hKMGaGT0a6bIDI3iPBlyDPdRZzNY=;
        b=czIKiGd6RBi4JYchUG90uFLOZCef8StdCQl9njXKf6DFwrA9bElyYQbISECgr9pcmO
         MPldJutM/sHNr5A/V2RUVzlpz5wSn9ExMboAYgK+ssgBJJRLt6DPf7zvmVcYoYp+kp6j
         RhK8UZNwBSBuAlG7rDT8VP7P4PTzMeB7qBINPKKcjif7Nz8CvcA5+eJyGGdSbh8N0pwM
         ZdvW1QvOR8CpbTEwxEHovSMLDiB9FKKXbTqGqMMPox3hfQ75GMd1aGm9UhS8T6vvn8g4
         HQdebqVeGPSxc2LyvSCeg3Vn8/stxd1D4sA+R4UdAVA18Hm98JfvDZ1WZrTo1iHCHVpN
         pdsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796708962; x=1797313762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HxXAG9Hhqw2G2fltVNn5kUYt32uEnjRDEQ5pdvpkE7Q=;
        b=hOerZsNufNUw8gLkLwhLHcxRPWGO9DdY4B/Lt628HR7O/lY7qt8R9zoIjzyAWTsXA/
         HQu/oNPH8WI2x2R058LXNgJkyQqxsMRYWC/C3GnHRf/TMB56cCf0FdXX6YBX0gXaTkEM
         htaBwHfZPHc5iX2IeDNTDUGXagVJzD2hybN3b/ro84QGbNvh9ZVxypZ9NJs3mlNxZXfq
         tLbjXGxZT1/jk6fsf1kd4ZLgH2IqkG/dtVIZK6TvYwMKtYeIHeoRuPT4BXklVXRtwa4e
         mtxeNX2PKipdl1cIxMgcv2T/+6HWGs45LgnudmWX9We8q1Nlm+eF0hSLk0F7qBqfFzA5
         x0pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708962; x=1797313762;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HxXAG9Hhqw2G2fltVNn5kUYt32uEnjRDEQ5pdvpkE7Q=;
        b=oZpxl6cmC8BfFlgeBmyYWJApBcOR794fLIx0pO2XOyu3hhViLu+XGYKFoRNNIwQLVZ
         a1YfG/oYZdexQYyhKrbn7c4j2XbnlQn/8wWSeIVXTvov2kRSSpiLZvwpRAu8qNEtJxa7
         FgxoAXBhmRSSll8AQgXeoiQum7f+Gdx6VVQwTiRJt+lrYgfufrG9rgTSiqgGo4y0x+Vu
         lm24+iyJrQr2QhrmgG6/qwy857sI9mmsK0jMPP+b8lpV8fBgcE2riB5+luVfY8lFhakR
         MZx5id28kLzbfEJBmWAL56BBjwOfN7EtTqRMewh+klOUFx6W8pnq6a1dSURHOha4C64L
         EUgQ==
X-Gm-Message-State: AB4q+uHmytnKLv1WstXvR1iAuCYEEqRaxdnkfOUuKAr1W3+H8WFK2YDH
	srKvDfVipm+7168rkKUodpFxmrsWItSEVJs6sEnues2XL1vch1908Y+nLkAJ2wchYZZ0wiog4Bm
	ae3CZLCPyQKY6TLGW42HszlXCCAYa8cs=
X-Gm-Gg: AZFdTZdK/uv6ph/+84PwxKhrmZVDaDWf+m9EdKYHSUGwHObJe2JBX+KDA0rZUNkptb9
	WrW4evbZib0s6ROg2BQENk+cVXtFKITaCW4Iv8pHc9ySP6Tu5SqNt/xqkfk6LqrZPKkee/kKOJK
	t6hq2YQVKgLKSp/DMGhYhDhD5xhj/B/R5tPflJuEnAB3MFE/cGbJXPQvdvP36BLXFYloinc/E7O
	8QPSDowTyff7Z5I4GmZ7RUWUTmewxQhFHXGzt/vFTIpIDJcFNHW5KM6O1FB8BVB9WuAFnd9CGXO
	gZL/znUMGainCdIyCs/vHApvL6ko1Yn4vm7+j7S4P97B7pWbA9JOc0jtdmHDujnEB6iTUZIQUjd
	TYbFzXWhuXH1yO76f6Zj3LEXDnEemkL7p9FAdQRM=
X-Received: by 2002:a05:6512:2312:b0:5c3:a0f1:c37 with SMTP id
 2adb3069b0e04-5c3a0f10d3bmr1111827e87.50.1796708962068; Mon, 07 Dec 2026
 21:49:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAP2AQ-DAJV7mrNZKCNzC3yxYe7jc0a-6tpBtvprDporktn2aCg@mail.gmail.com>
In-Reply-To: <CAP2AQ-DAJV7mrNZKCNzC3yxYe7jc0a-6tpBtvprDporktn2aCg@mail.gmail.com>
From: henry martin <bsdhenrymartin@gmail.com>
Date: Tue, 8 Dec 2026 13:49:10 +0800
X-Gm-Features: Aa3M54olcrNWqVftcyk2qKm1s286-BGhGVLNB_vHALV3fFaIdIY7NnOH3z1U_7E
Message-ID: <CAEnQdOqZvr+Lw3iPUqv1hmHX6nTKnCydSfaAYDiNuQg=FrWnRw@mail.gmail.com>
Subject: Re: [PATCH net v3] net: fix xfrm_state refcount underflow and leak in
 skb_ext COW
To: =?UTF-8?B?w5Z6Z8O8biBLw7xsdGVraW4=?= <ozgunkultekin@gmail.com>
Cc: netdev@vger.kernel.org, Steffen Klassert <steffen.klassert@secunet.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ozgun,

Thanks a lot for the thorough testing and detailed report. Really
appreciate you running both reproducers and all controls twice on
v7.4-rc5 with KASAN, and confirming the results across the different
distro kernels. The patch has already been merged into the branch.

Best,
Henry

=C3=96zg=C3=BCn K=C3=BCltekin <ozgunkultekin@gmail.com> =E4=BA=8E2026=E5=B9=
=B412=E6=9C=884=E6=97=A5=E5=91=A8=E4=BA=94 20:15=E5=86=99=E9=81=93=EF=BC=9A

>
> Henry,
>
> We tested this v3 patch against two independent reproducers on
> v7.4-rc5 with KASAN. Both triggers and all controls completed cleanly
> in two runs each, with tainted=3D0. The one-line change from our earlier
> report also passed the same test.
>
> An unprivileged local user who can create a user namespace can drop
> extra references on an inbound xfrm_state until it is freed while still
> VALID and linked in the SAD hashes. Later lookups and flushes access the
> freed object. We reproduced this as uid 1000 on Debian 13
> 6.12.118+deb13-cloud-amd64, Debian 12 6.1.0-57-cloud-amd64 and Fedora
> 45 7.3.6-300.fc45. The MPTCP trigger caused a refcount underflow and a
> panic in two runs on each current distribution kernel. The tc trigger
> on Fedora produced the warning and refcount messages in two runs,
> after which the guest hung without a panic.
>
> On v7.4-rc5 with KASAN, the MPTCP trigger produced a
> slab-use-after-free in xfrm_dst_check in two runs. The tc trigger
> produced a slab-use-after-free in xfrm_state_flush, with the object
> freed by xfrm_state_gc_task, in two runs. The serial consoles attached
> as kernel-logs.txt contain these stock-kernel results, both sets of
> patched runs, kernel version strings, uid and run timestamps.
>
> The shared-extension mechanism is the one described in your v3 patch:
> __skb_ext_del() leaves the sec_path offset live in a shared extension
> block, while skb_ext_maybe_cow() takes references according to the
> source skb's active bit. The private copy later releases references
> according to the copied offset. Your patch makes the copy side use the
> extension's presence instead.
>
> Affected by source: v5.0 through torvalds master 19cc08c1a6a6, checked
> on 2026-12-01. Fixes: 4165079ba328 ("net: switch secpath to use skb
> extension infrastructure").
>
> The public thread is "[PATCH net v3] net: fix xfrm_state refcount
> underflow and leak in skb_ext COW", Message-ID
> 20261125020718.261041-1-bsdhenrymartin@gmail.com. Both reproducers and
> a README are attached in reproducer.txt.
>
> Thanks,
> ozgun kultekin, wakefield (wakefield.co)
