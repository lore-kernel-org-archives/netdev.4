Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797244502;
	b=LtMcs8AWxP225QP/46AfCFiZveSNpQCnXr8ztqkv/5/SVH1SIbou8noT7QLke4ka1q2n
	 gkkuZzlJdBlb7D70B7GOokqHldX+xdFPR2SmozYijyuK1aTF6KCqEQz+DIZFFZ/rMK45R
	 c94EmSsDLLFI6SsFVlwizbCcY/hLkmCC1AC+Y+MJWyKdXM/+5ZDn7hOH8h8A7yzPkMaok
	 o5bPVPjsbE/Uf0H7ukY2UIocQWAeHqMuCB04RcFyxfvN3utY30FFuCMjV0cs2iTfJOgsE
	 2aHPPLDNs1GJvk+NxUd3MJGewAX3dSMY9nlDTPkfxbBuFSzHphHBiPafo5LgRjAmPhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
	b=xO9cdwm4Fe3cnDqfASI1THR8VaPeMT0hJnrnAONfZ6OppMgtHRDOntLhKg6iW548vLiM
	 Lu4WTCM3R+a5m5FjE+D89sXKcHbxIjL7Pk/5hTUOKpP9FxKSDfDGMnQwRtS+tP3udx+F5
	 ydLiN4MevhKpdBHLb3hNrYiPepUJ7xsIvXmZ6HGh+JX7xPND0q3C/eX126REEydlM2EcY
	 1erAXPXozKMUGNi3+6DdTdZu6kHEKjhccNfzY2YdVyGJvUxS6Jwbixg2QP2WifeLrw9Vl
	 bsHcC3psZ3D5BXy2cWqhIyHIlxCUU724fJPYtMipLCk5OlvM+96ILisksMeLzDJDE9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHetIXrL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5482A606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5482A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHetIXrL
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be4fea434bso2700901e87.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 02:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797244499; cv=none;
        d=google.com; s=arc-20260327;
        b=eSl0eTTzOovINkLFO8Ov2OS7HU5iZeP4R/PkuT3Ww9yBSeRUWCxRGZhcm8ixsC8QBU
         hRJRlPlN5jZg81aEa8QRAct+ikYf/esx/XcbnVJQmRdNnI1kz4P8v76AZisVH1aJ/TG9
         xhEjtudF4fbMjfjEgUuFjoRu0qZU78/9nLkJyrzkUMRJW5SXttl9BMmgZMmLNRiYfN2R
         74z/N+9NeOhAHYF3cRSxHqftcsHK4L1qgOr2kySNIZA/7x/wNVLQrPBV63lbsZm1tNVq
         bCtvA16e0ON8hL8LRDLuC5GxNzMP0hJIoV2OQpdJI8Qzlw66ZwuRSXyOjvJxipUZdCEe
         mbpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
        fh=VMMDME1KLEr8PkpXHB80N4dlGLzSU7WC1myJpLJRqc8=;
        b=LYRBl2i8mF+H8IZJhwPVJ8r6oU7idStfShdrlAN5/itsjBAhooKmaR7Pj2CBpFz+G6
         iqsM8ZIbS8e/hopERSyiR4k3i1ySxHeOJk0dXKw7f6laMxI9wlLErMK9VE7dr+TPOIk9
         uQqevJo6BoH0y+H35CKqsW+UPJnvh/AOcWrKt3SyOq1XO1NsUDgWY7S3l8h4hGtsJSXg
         W/xq7F0i/PLRTJHBRcbtldoXhhSKxmgK8Nvfr0vHtB7N3PodQP6tJwXr4XzfISD/zVe/
         eKNNMGXzqgcaYvxLKEjL19Md8p98D9+U4N/KTpVsBunsjb9DmjLBYXARNpaloo+voiZY
         KlJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244499; x=1797849299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
        b=DHetIXrLNeYnNf6agNjO5hQ8Pk6R6TEldMFhte2M9b9Xf40eOwddV4wvjTqf/31jAz
         e/GajwdDz9IhxNLERgFmQhaIT4af3p+2G8gIasRPVfypXhWSzIJcqdnJtNI+cfwn3n1k
         gN41N9Ys3DEaKj5OiOQjOTZsHtRrwJWM5S1YHfiDoLDHkp3UrvxZ3gh7ZR2P/80Xyr2/
         lnuwdzfTh/pdHLRmT+wCJBQvQ7qxYtA/VjqyLSUWJA2Y2qy5ab6moDvZBLWBylhg5neM
         eaWvPpYpwlMzh/Tzy16gzua3bfOr7S9gRr55sh6I+xrYoaKbnStkumXA0ukPOT4DmjwB
         gACA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244499; x=1797849299;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
        b=l36e3JT3sC3UOifNZWK+4NNSkgYxbN84ciS2yq7MsbaJKzWDHpGiKoDbIFFp1JxD6H
         Sd5aBQ+vk2ragIgh7pVAPg41RQ0WZdVZ6HJ5lq3u7ZzUe66P8uL3WDP5+a1SHUpC0m+5
         ZqxGDflM4K2WGZHCK5UK92hJ9IxvfvhA0+WJpNs7KPOXjRS+Sw9/rxj6vQsO2J/Q5Lxq
         naG7qEthGCM29fs6jpOh5rSsQq7s0wVM6eZYc+PZYeRlxmokaLHNcF2C4GjENYfdfIlY
         aLBZQgipw8VrNGoxmtIIPBI23xVSEyKBjjtDpTgTqBsmCe5s6TLo1JEPJFGwj43lOVP/
         vcjw==
X-Forwarded-Encrypted: i=1; AL+hErEQNHowzgtmQk6SYlu2nGfmMlazx6zaW03XTw82g5pipXTlzaRj2Oyii2ul9q+wLqqazofDc8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4meM5vs1aPPSe+2XQCB1Mil2tWDMHrb/PuYP79V9MRnP3l7DO
	R0GXEsBuRvtIlqvSeeZfnCKoG7dH+OM3s3E3A95oBpNHyy+9+KJQ5wVHjZc8Nrp6JWGwyDleOez
	nZX0q9NrRsTvnxDNex8ZNT1smnOAnZsM=
X-Gm-Gg: AZFdTZeBWQKuxhD9EtVN3VQffetIUTCUVJpTnOl4bsIYvXgM4qoFFfypeLoQzS3NFuG
	crfZquzXCw/9MNcsnnudfskjckiYObJArjx5NFsjuHTcDYUy4iK+KDo5aYNSqBn30riYXprykfV
	yaJ7Hrh+9KukTKEu5nIqQ+dYI6vQfxQwaQDrBM9QLkUva+AZM/+Pc0ezci/B1DZGbeoRn+iQhVU
	ce1hY5LbBTGu96YDklBRX+voQ/GfbyG7kwKHKg0B2FhO+lp0ElKRFtqRXme/Cf4bAII8m2jB02F
	LulnzqG4ApF/So/YiosUnnCYY16hEztvojkcAlNd+M7hO02ZjEmCBTjmeANrmHiF9twfSIYE/fz
	FoK0CJApGDEliO1trwDKz3SGyZ6EFbMWyaJ5NxQJnFvPtIKOv1h4JN6JskUw=
X-Received: by 2002:a05:6512:12c2:b0:5c4:fd2c:2388 with SMTP id
 2adb3069b0e04-5c51280aae0mr1370615e87.27.1797244499155; Mon, 14 Dec 2026
 02:34:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120220330.1067165-1-demyansh@gmail.com>
In-Reply-To: <20261120220330.1067165-1-demyansh@gmail.com>
From: Demian Shulhan <demyansh@gmail.com>
Date: Mon, 14 Dec 2026 11:34:47 +0100
X-Gm-Features: Aa3M54p0tjhKSZukJOLOSpCK6GYdATa3pcEdO-iK2AS3_o2jopjzh7rYpJxcUsA
Message-ID: <CAOLeWCub=9NAqpOMJVg9NUhtaO7JCZ8RxQOzAKms2FcxiHV05A@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] arm64: csum: Add fused copy and Internet checksum
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>, David Laight <david.laight.linux@gmail.com>, 
	Nathan Chancellor <nathan@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Gow <david@davidgow.net>, 
	Brendan Higgins <brendan.higgins@linux.dev>, linux-arm-kernel@lists.infradead.org, 
	netdev@vger.kernel.org, kunit-dev@googlegroups.com, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi All,

Gentle ping on this v3 series.
Please let me know if any changes are needed.

Thanks,
Demian

=D0=BF=D1=82, 20 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 23:0=
3 Demian Shulhan <demyansh@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Add a single-pass csum_partial_copy_nocheck() for arm64 and KUnit
> coverage (plus an optional throughput benchmark) in checksum_kunit.
>
> On ARM Neoverse-V2 (3.0 GHz), this reaches 39.2-45.1 GB/s aligned
> (1.8-1.9x) and 36.5-43.8 GB/s unaligned (2.0-2.2x) for >=3D 1368B buffers
> vs generic memcpy() + csum_partial().
>
> Changes in v3:
> - Use a 64B carry-tree primitive unrolled 4x to 256B (~21 insns/64B,
>   pure leaf function, zero spills on GCC 15 and Clang 21).
> - Align @src to 16B for len >=3D 272, stashing the odd-offset bit in
>   bit 62 of the carry counter.
> - Add zero-length, 72/256/272B threshold, and dst[-1]/dst[len]
>   sentinel checks to checksum_kunit.
>
> Changes in v2:
> - Drop the NEON path and separate csum-copy* files, folding the scalar
>   implementation directly into arch/arm64/lib/csum.c (resolves the
>   <asm/neon-intrinsics.h> include issue noted by Nathan Chancellor).
> - Switch the scalar loop to four __uint128_t accumulators (David Laight).
> - Canonicalize 0xffff (-0) to 0x0000 (+0) after csum_fold() in KUnit to
>   fix x86_64 test failures on zero/all-zero inputs (Jakub Kicinski).
>
> Link: https://lore.kernel.org/r/20261114045500.v2-1-demyansh@gmail.com
>
> Demian Shulhan (2):
>   arm64: csum: Add fused copy and Internet checksum
>   lib/tests: checksum: Add KUnit tests for csum_partial_copy_nocheck()
>
>  arch/arm64/include/asm/checksum.h |   3 +
>  arch/arm64/lib/csum.c             | 189 +++++++++++++
>  lib/Kconfig.debug                 |  10 +
>  lib/tests/checksum_kunit.c        | 453 ++++++++++++++++++++++++++++++
>  4 files changed, 655 insertions(+)
>
>
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> --
> 2.53.0
>
