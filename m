Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796338678;
	b=TchtZT66WT5OBAv5AlG25q1b4BuS9Kof5SDmqL8R386XMNuEszufwNYYHYwEVGXjk69F
	 kozSbDoezvH6Bzk+jkY7gGr8Q3DRDmhl8jI21lqUrvKFGuIEK2a13qWmJ8OQrCZS9Eroo
	 fEf4Zrfu5DCyukWgggnQ6hxrpK6CgfvOxAW6bag4XKE20QWhrX1uQF7Ykcm9uGCptw43m
	 4IcAXZpQLwMHUqYF57IRLIXGtkC8WsibVKfIZe8Kpzpfq02FUDDYOHY0ZibSlmgHRtlNH
	 I0rAQfXjeSTYQPdgkmlm5yF5Ry2Lmw0cIjdJVxQSH6jhIq7vQn2GSrRMwNmx6HvmS3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TLC1g9qmaHDqD+h3NkKnq2NefmLTFbMrjzIszsI6oj8=;
	b=Yhp4z/QuU0UWFDRW70NhnQiwhciGrUg3w0IXXJ6R7WSgYAQO/+BxDyT9Ut/LJXFR8I/0
	 jpi3OOzYPoZTZ8i4pxn8YoZFVfbASGUGlXOgx9RGYq3HlkV2ihAOzWZcN98MNlX9GN72k
	 7Pz84iXawJur1VA85a/lNaaRmoJEmaCEjClKVAvTPuxeFf9lGmZdZIIlOp9Ab7ohk6bWs
	 CapJ0L/UMXoWFGhDCkroam3gy9hP8iimzK44iQeY6GehIF8mZD6kVFzlIzkV/9ow5ieI8
	 8/XAFqP1cYBqbMtRqu1OJt86ReS4gevzBZpV3jK8uYsHjoEJubVcjiFEVtm9uwofnsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Aw1Bq4qW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D95606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 22:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D95606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Aw1Bq4qW
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2af4c8d00so849231c88.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 14:57:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796338677; cv=none;
        d=google.com; s=arc-20260327;
        b=Bolji4fDnVGKq7hgH1NcH5PoL1jKpwA29dthFku2Eqq6ONVVKUlKjv7VlMRZwjGHRQ
         sh+6075GR4GuCm1TIiWyLPq2I9IpnWBHm4ifZLNdTo1QTrpQYld+1M5SZMfSgOG/zUtk
         NTVKB3w3Hm/2comijxoVKNDOGkMvKWrXhOj36cfqnAr1ezBlAvrU7q9wlbcAvGN2qGey
         hcgDkM2cDZIXhHJFOx0v8ELFaMny5jW0uLB7lesVR2CqBznA/6nTHeVd6wvRq4/6H0rN
         dq8hX/3h/FSKxa8Ud8OqdK3uTQ7HJYudKYG2POAiXhVRyMCZnsgZ5fM5WQtzYr7jBkMy
         BdpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TLC1g9qmaHDqD+h3NkKnq2NefmLTFbMrjzIszsI6oj8=;
        fh=Vjm70N3HoOX+bW2G3aAuP07f2/01HdORAGz/3iqosgw=;
        b=ihvXddKzGpU82GH9edwuQ7N7W0hjq3Q1CDTK3hl6FRo0Arktk5zr3U6aXyQanwsZIM
         91F706yLKoUaDah9igii8C/ArFHy4cWHNzflICApCu79drNkSHkEOBUyjCo5sT3JQJ3v
         tVVY2ZHOpRF+5chYXhtiXB3ZoM+c2kTDq2cXUpi/gfzPi0TxxnUCDkGP+9EgYgK07Rwc
         CBAb5OQNffy//4csYodMZr63xoGs4ilZIW66aoDwDPifdBOqCD51PUFfP4VD5y/OwtN2
         acLqr5nES9rNrsF+etH1AlEXh7PjA/xVKhUUh91XHiAbH1zd6R8HrhS6hFzigKhmJzol
         xB/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796338677; x=1796943477; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TLC1g9qmaHDqD+h3NkKnq2NefmLTFbMrjzIszsI6oj8=;
        b=Aw1Bq4qWQxlegIkT7sjCAEnSP0+1I+AbfVajnIKtJs/MyvEDIer0W7TmxJsbVtuwn/
         5q+Mp2s9F/fE5k2NMkkuQlJZiY1LYyk2ZxE5T1ENSbl7lIQdt/Ie20d15WdURYLs1K/2
         5nsuOGSjKiiZPxYIeqAdGsEXvUWBBZG1foVvOkQEAWvO/pExdHVcU1dI6pzA1725XGt5
         jbC3g+81i6u90a12dWS/Xjn3O2A8di+8XY8wzwleMpFok141FY6ZGb2uLOP/6dWfBcKz
         y/ZwaBb55FIHPPPGwbehj6XOBNhNv8gRoOdRXs3TBlZLqwKSXzTvcOYZjZKokiIDJ2su
         2pxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338677; x=1796943477;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLC1g9qmaHDqD+h3NkKnq2NefmLTFbMrjzIszsI6oj8=;
        b=bv6n5tB0MGTzfWRAJ+ccvfcNBD2K9d1N4QpSATZ6FgpU0y+uHjEvRdcgyIAHwRe3s9
         690HxQnNlK/rWQXDzolNnBcOlOltfT3BTpio3UGh56KK9klZIzAzTp3knHLKQeGKrZiC
         sMQ8LjmS6zLZ0GFQsKwzx1xrR1+vuZLL8FQDMezq/roMNb0hZasFXDwQH4XtPVs1Gyi1
         ICa1wd69YazvhaYLLlxT0N8070ZNteDzEwtzIBeOJqBTW2LPJSPzGkA3udi2siM98BNb
         3HIDA77uredSdeHk8+UtYzAgCLnT6gR5qHYuXKEAmLQGFzooxHjSmJRlxCaV6sATWn1v
         f1SQ==
X-Forwarded-Encrypted: i=1; AL+hErEc2A61alBoHH1tBKd+VQwnfQm7xDVNoB7+zx+COfJrAwHC2Z+v1rrH3MT27L2/J8A7Gle8aFM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HL8VWA9Zg8xZlgFsvLQsnkNnN58Yzet51RHdiOcgXNL6pVACY
	Cjta1XY9mikWHIdysVM181+c2NlmQjIjTsj0G+8tHjumbRmBSzIvA4GISmSBGuuKgTCMnQ6s9N1
	5KZ6Hpr/icfOecpaad25E9fx1sv1KgO6FRovW3rJ5
X-Gm-Gg: AZFdTZchDiGFLcpCeTWybLpbrjsQt5Ht9ex5JfA7RUWZBnEGkSK9XgVq3AWCYiPEhRg
	qQM16wUE6uHBES3Bnk52L86n/LkUQPX+Bs4uyOc/OLRKBze7g13gg9/tJQoQk+3h2LBD2bsdOF4
	no2P9RgVxc8mmW1ksFb67ORPEO9dog9UvPauwePgB7dnTuAWGe0SFbe/6wGuqXeRpmQ+KEEccEp
	jdcgSrKDQZ5r0Qy7iA6EGv86Ws2cdlTBS+85FU339x8Hji8aJoUhvSv3kOfrbGFvBKm9AxOLSFw
	KGsUVegDLSAIY/2qdNPdXb1i6mdXPj052Foo1P+LUYze0N6k6evkMhYrAr+NK63Bu/rDT6gBUFU
	ZqUFc1PdnTORXf4+EOWn33A3TFaw7yLJho3E=
X-Received: by 2002:a05:701b:4590:20b0:1b3:aee5:20c5 with SMTP id
 a92af1059eb24-1b5d7114170mr270649c88.22.1796338676534; Thu, 03 Dec 2026
 14:57:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <26fb4276-5615-45fb-9cb9-fa5e872d8e7b@kernel.org>
 <0469d224-3baa-48c2-9d28-ac0d9fa2ec73@kernel.org> <CAHwYsirFS4nAuvXQA-eOgqq8n=29tfvvUvuk2QygrbCt0pcz3w@mail.gmail.com>
 <CADWJPTvhKh9twnA3Hs8w5-yA0uq6wnY=eXANf4hT4jjmVOz1Ag@mail.gmail.com>
 <b3795455-a237-48a0-890e-97165d218260@kernel.org> <CADWJPTvOQnFreBBRJdhhSX5vdp7pCh7VrVJFrGEDJdC=RpfW8Q@mail.gmail.com>
 <b5c9e1c2-bc02-4b47-bcbd-a660f86410ca@kernel.org> <549b8f9a-f175-451f-be60-97ecb8a3d092@kernel.org>
In-Reply-To: <549b8f9a-f175-451f-be60-97ecb8a3d092@kernel.org>
From: Sheena Mohan <sheenamo@google.com>
Date: Thu, 3 Dec 2026 14:57:45 -0800
X-Gm-Features: Aa3M54oV8u6NGrHYsXknHnofvn8wwdlkr1HZCC0ySr9K_J16cHEF2gkxbP8A35c
Message-ID: <CADWJPTta7+wEBxDRzxgyG6gBqvXGLc6n97Yfets5JNjVfZYofw@mail.gmail.com>
Subject: Re: [TEST] Google's Netdev-CI: missing results
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Pin-yen Lin <treapking@google.com>, Netdev <netdev@vger.kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Jakub Kicinski <kuba@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:37=E2=80=AFAM Matthieu Baerts <matttbe@kernel.org>=
 wrote:
>
> Hi Sheena,
>
> On 24/11/2026 17:08, Matthieu Baerts wrote:
> > Thanks for that! I just re-enabled the IDPF remote while you are lookin=
g
> > into that.
>
> FYI, the IDPF runner didn't get any results in 2 of the 3 builds from
> yesterday. I didn't disable it yet. Was it expected?
>
> > Note that I kept testEthtool test ignored because it seems to
> > be failing for more than a week.
>
> It is no longer ignored.
>
> Also, I had to ignore macsec-py and vlan-py tests with GVE (joining
> bond-options-sh which is unstable for a while): since the
> net-next-hw-2026-12-01--00-00 build, they appear as 'fail'.
>
> I don't think this is a kernel regression: in fact, they were already
> failing before, but they were reported as 'pass' to NIPA! e.g.
>
> - pass:
> https://gve-netdev-nipa.static.usercontent.goog/results/202611300808-36c7=
35af-cb9e-4980-b532-4b13683c55e3/vlan-py/logs.html
> - fail:
> https://gve-netdev-nipa.static.usercontent.goog/results/202611301611-3f64=
7aa8-b1ed-467e-b00f-14ade3a024f8/vlan-py/logs.html
>
> Exactly the same content, but not the same result on NIPA's side. Did
> you fix something on your side? Are there any other failures not
> properly reported to NIPA?
>
> (About the failure: The failing step is always a ping over a software
> VLAN interface ("Destination Host Unreachable"). Maybe the network
> between the VMs drops VLAN-tagged frames? If so, these subtests should
> probably be skipped or marked as expected failures on gve-nipa, no?)
>
> Cheers,
> Matt

Hi Matt,

> FYI, the IDPF runner didn't get any results in 2 of the 3 builds from
> yesterday. I didn't disable it yet. Was it expected?

It is not expected. Thanks for keeping it enabled. Those two runs had
Bare Metal instance setup failures. We have added retry logic for
these failures now, but we will investigate further to avoid these
infrastructure failures.

Thanks for confirming the testEthtool test fixes.

> Are there any other failures not properly reported to NIPA?

We merged an executor parser change on our side on Nov 30, so in case
there was any misreporting, new test runs will catch it. We also
updated the "# XFAIL" subtests to reflect as "skip" instead of "pass"
in our published JSON. (example gro-lro-py:
https://netdev.bots.linux.dev/flakes.html?tn-needle=3Dgoogle-idpf&min-flip=
=3D0&br-pfx=3Dnet-next-hw&ld-cases=3D1).
Please let us know if this looks correct. We are also checking our
tests to ensure proper reporting is accounted for.

> (About the failure: The failing step is always a ping over a software
> VLAN interface ("Destination Host Unreachable"). Maybe the network
> between the VMs drops VLAN-tagged frames? If so, these subtests should
> probably be skipped or marked as expected failures on gve-nipa, no?)

To ensure the tests are skipped or marked as expected failures, we may
need driver or test updates. We will follow up to skip/disable those
unsupported subtests.

Thanks,
Sheena
