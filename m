Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796927314;
	b=e4zDrLRnxkMW5HElaw4+JHhIdEOB/GWnUjB0NdZ0FhG1DasFxEqxGLhTs00ayXYn4h4u
	 7suMOT/1D9VtiOrS60g51HV2Pu23j5gHJ0EeumMf932n8dxV7sAsDmwLnST/rKGlbceVS
	 e+2Mo2Iq8Rd8tbHQrfFRy/k4DZYBfK/XIl7QLDWolHLBihnZTxU0yySJI58rwhz6VOBW/
	 bn9oK2MuSPArUWFQgT7tb5LzYHMelcqG/Jvb4+cc772Xyk3i4HiyNio66z9FoiUsFcxdQ
	 zF9wh6hh5+U75mJefQlp3ROGoG8/S8sJkrWcutJB7oD/x2Hz3UMpWC4eji42uRBsiQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
	b=0+gyiAyFfPNk7gIJWKzrhOhYE755mBawlkLY117nKWmm7oc2+ALXeo6w2r13B1LOZGVG
	 aGrwXx3zXBDFS1zt798jKPTnQfQbN2WxErzDhfdN5NvJb/oGRHUn3OLAhHRrVFcvGGw2Y
	 AdTF5j1v78wadU3u5QSS6VHeLrPCbq7yZajj+tHCWgRzSmQHD0Fnrv2YYELoIhI/0jwpI
	 xZ25Tn+40Oh4Jtuo4lagxOqzU/M2cztVX+iP29U5/Ml012a2clymeKzIe8a6FIL2LK8ZT
	 4YyCuVO4Aa60wZhK/hraCRjnK76n7KM1agrOsYhbv+s9K9R1ukIsvjXeV0WPDkcAcOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=hQTeL4BN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67040606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67040606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=hQTeL4BN
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b3402105b9so768267b3.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:28:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796927313; cv=none;
        d=google.com; s=arc-20260327;
        b=R/WQgfNggDQhWI35/MItrlWYxDxSyZQh+zTtuOeOYF+8iERRXmlUsBQ/vftJwYTKvo
         bkbzYTcf28lDIHzbSimrhcqIkcdUBXvVMhIO3mdp/l9ee7VO9WNCz+g5SFKOQOzftBsk
         8ex+RaHDMr01yLFM3zh5Puuu0OGycNtaTPWyQrACRZpmbZIWUAPBbm++TX9je7pM0Tz3
         B5iiZtxr6Wj6A7bqWyGE/hH/sy1tRpMV/pBfrChihXRhiazx4FqH2dW7g87Rw+RWxPAJ
         /0kw+hIimqex2Fz4ig1fTMHP98s85R+Hra5LbUFY1uBQYWTBcbQzXtuO1LutQqIIJ1/b
         8iBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
        fh=e4pJAnvICSO/N3Ev9qi2aotrVKebgbUhnw4ezgWZatQ=;
        b=OZXu2uggVKlbsdiy0okrapZyQYIofmmbwaDfkTDIlLow2Ze7uu4zuw97qo7/LXvH5d
         Kf9QyxCvFQRqoA0oWxgHfg1GKKxkLQ1qx9rL829kWDiphvcDXywu/R4VEQlcnUIadiS/
         h2xQEU15DqEi3wAEynkUMKN1UTCmQ1g9187UJgVl5rB2jt/UMOLgAQvPPj/nU0LKR0bI
         rEW0uxZQA2oGBzEQiiHuBTVamVLi3rmaRaqrwTPVWeFFpgDs1LurFs3ljcbkc4raPFSb
         PMFPbKf2hYNBAL9FARqYmyesLcvc18ki611mDcW1DrVTOd31hZAUMZEGYKF0ud3kOcf9
         aFZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796927313; x=1797532113; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
        b=hQTeL4BNWO4G0aHhy8NUOPGzG6Yulva+wYm6G/19QekBYxu0Xnh5TKa1oHYG8BxcXg
         Y6HV+Lc8sSvAcLmzRaL0OM4lULBs9+ePzwUFE6vkp69z2QJFvg01M9MGgs6OuylcXVe4
         8VPr0plJrXtheZMde/E00UPzvbO9vA6qrQhjMhs9F0p0pw1f8fF93Lx1mUkhlvSgldRo
         NyGkLjVotyoDy0N0e2gt8FRQAxyr6xhz2ct1aN+c5aX8vzFmbaVg2Au1cPrul7v19prC
         sX+qWAwPvYEMouyp/RD3cykKz7BrKQ1bC4XyypqhT7j0vGjnTWhTXKtxedMoPi5XPE3v
         awxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927313; x=1797532113;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P738f+xO11zc8N8dp059MNnsVTreOoWDl2Fcrf6Aotc=;
        b=NbjciB/5CLpVHRxxW6h7fmSlSIJyM0SeXYJMgrPdJIwDZfa5fXTCQt5uQdDV24hmJ0
         4s8MHPdi+96NheBP/zhm0kfsn6eg/Q+mN16Xuy6+NZZZji10KOKzfv0psllQ9XKIgvHE
         XOKz6vWWL1XqpNHoxKrSIkQHx5K7BR743I8aYHqLQzhXWc59SSQlNENc83TndXAX7y2T
         tdgU2Yu/+r7aAVeoYPmwiG91WF+TC9NELU0WZhIeMXU9Zk6WgjUIQG+PQNRN95W6t0sE
         GFKVHJqGx4I6eErX+JEFW72/felfmQPWoIeZpUJ8lyu3nT3sD8smVpKjIYfhwucwGMzL
         S1eA==
X-Forwarded-Encrypted: i=1; AL+hErHMsQ6Vnsfu2mWiaEy7JNFCeElmKrOG5tkhbOh/2Rur+b1C4893UIKEO10gFHdyIUbaBSbyW7s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qffB0WM+i0xsorx0K/vRQduomPJsNfbJDWbDEQ9TR/6QMalqv
	aNJm/69ihn77Cv5AAjeB31ZCuYtTG+Rw021+aWjJpFf0bpm1Ly1/S/HIuaQpFzUhKYuR/I2sSTi
	vN8E3EjS8k7jj6yTM1dm8qDHSc8cdZToe98Iy5qFLdQ==
X-Gm-Gg: AZFdTZdtAKqZLyIEGfQUUu0m6GW0K5xDKQ5THTjwkYC6npTHS7j5qsCFTG9UIOifFvY
	/p0MiRzVOmw63aFvLTGuVbu1P/r5ny/7PwWObpa+lw+uuPliTL2U6ZgdoXQcXhL6wm1eHHtk/lq
	swO4+2VXZmNe5j93lcCtXGY+W9aIOxV3VbyXWCkPwcE59lfMa6kJaGFETG0f2CwqRa+d8MmMzGi
	y945IeJp+hePblIKxVFLTsdAD1XG8tC/lER4igEfVW+otnTWM8oNMfOihYXaP5Ddwbulwv/WZjZ
	Ae4UyxAAXKjS4q5++qkjRKImOGUKfiH6EB7jhByw+ZI9kqR8+HH0zv8TgNBzghw2q+THOkuS6BT
	qtvZjl+ggLN12sVG9iMPGM1JHmgOK4dYtDaJQsmQg3nPcl+LjbdLtkigE/yzmQBFzssbUyEOdS4
	ehxARq2w44oe9juec19Ch1XLA82R3Q3aYymtajHn48x+Y936XYbrcBGMHBsW/kNgEWlMOGvYjMT
	+9PQRPjZ6SuwItcN9E3ogQ9kjvOsw==
X-Received: by 2002:a05:690c:7442:b0:8b5:9561:c874 with SMTP id
 00721157ae682-8b735af1e1amr28078987b3.59.1796927313236; Thu, 10 Dec 2026
 10:28:33 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107184437.2783174-1-omar@blockcast.net> <20261201003458.3731956-1-antonio@mandelbit.com>
In-Reply-To: <20261201003458.3731956-1-antonio@mandelbit.com>
From: Omar Ramadan <omar@blockcast.net>
Date: Thu, 10 Dec 2026 10:28:21 -0800
X-Gm-Features: Aa3M54pFwtAX26TbWqBnid-aVugqNx5dplBqrMUVqSTi3uytjptWxHKfQIgpxqk
Message-ID: <CAEx2XGz_Us1PAX61ikuw74UYXh=5rG+mQYUy8yVN5d746zJbnw@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 0/9] amt: relay replication offload provider
 contract (RFC, not for merge, seeking a provider)
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: Taehee Yoo <ap420073@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	michael.chan@broadcom.com, pavan.chebbi@broadcom.com, saeedm@nvidia.com, 
	leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com, brett.creeley@amd.com, 
	sgoutham@marvell.com, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org, 
	Ido Schimmel <idosch@nvidia.com>, Satish Kharat <satishkh@cisco.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 01 Dec 2026 01:34:47 +0100, Antonio Quartulli wrote:
> I'd shrink it to "member added/removed" notifications plus an
> offloaded state, and leave retry and capacity decisions to the driver

Agreed, and thank you for building it. I checked your points against
the branch: all held, in whole or in part.

v2 will be rebased on net-next once the amt series it depends on
(limits and IPv6 respins, on the list) have applied, so that NIPA and
Sashiko can review it. It will:

- put an ops pointer in struct net_device, no registry: bind, unbind,
  member_add, member_del and xmit (consumed or fallback);
- drop epochs, generations, op_timeout_ms, the op budget, the ENOSPC
  hysteresis, replay, ingress and the punt rule;
- go netlink only: NLA_POLICY_MAX on the mode, read-only state, counters
  in IFLA_STATS_LINK_XSTATS and OFFLOAD_XSTATS, health in the driver's
  devlink, no sysfs or module parameters, with the rt-link.yaml entry
  for amt as a separate first patch;
- move the selftest to drivers/net/netdevsim with lib.sh and YNL, and
  KUnit to its own file. The AMT=y, KUNIT=m link failure is only in v1,
  not in the posted series.

One part is still more than you asked for. So that a joining gateway
is not left without traffic, amt serves a group in software while a
member change is queued, which needs a small relay-owned object per
(family, group) and a bounded per-relay event queue. Is that too much
for the core?

> Please explain in the cover letter why neither fits.

I will. v1's claim that nothing models one-to-N replication was wrong:
TC flower with N tunnel_key and mirred does it, and so does the VXLAN
MDB for VXLAN. What they do not model is membership learned in-band from
IGMPv3/MLDv2 inside authenticated Membership Updates and expiring on a
timer. Only that is fundamental, and I will say what building on flower
would cost.

Two questions, since there is no real driver yet:

- amt has no changelink, so switching a relay to offload recreates it
  and drops its tunnels. Acceptable for v1?
- For a stream_dev that is a VLAN, bond or macvlan over the capable
  port: forward the ops pointer, walk the lower devices, or no offload
  in v1?


--
Omar
