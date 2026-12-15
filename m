Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329691;
	b=dUeh0jfFwdp6yz02ej8BZNzFz0cZGpowO2lObrYAn+C1hkDcJrIiZDcAtJeTM9d9olS1
	 S9YP1IX5YF1FSl494FjYa2QKbaoWmXrn/W8x5wQu6neQd4u+8xm8DGniJLCmDmv/yF9yw
	 RInPykjPlz6VKn5g1Okgz5cNVbdAJnTtKkmRr/ZfAWqSX/rlKKz2AeceFAKuDuleE/soN
	 ECVWp1VJw6PSBT1co+rxOsswbhgKR6zncZP+pn2SyAqNWmg+noSaYYL++0YEHi8aaiZKI
	 x0ni6dBMDFCOMKB21je5WEMvURq9xlvNhY/prCD1KR6GYWtzFfBUBsLwzI+ehAO3UTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ZiFbbRj7dN5Zd+i8GUj1bgVC4ayXqOYfOEYBZblMQpk=;
	b=a2Eh6NhS2mGfFEMSM4L3xyUsDB9NZ8dJHhK+iu8GRygXN7ruAshRp1lYKTFvwZh9wGFj
	 HOT3fh7PonajBPudeQlYHzgBCEbZuD1OkJUpVi89IHrAaYyCEVSI7ohmsvu490b4w0UyN
	 /X9rIHNgsknSuAdX4BoO5XaFOArCp1FNKuoqM5Ne7OFPWzdu5sg8e9xRdj3GU+1tUk7zJ
	 laVU8TR+d3z3MBZI3mUcSu93dsd8H5K0968WUGFDjQiUWe+oKV8i88cBJ/yceDBmk42b4
	 qNtrKkzozbEa63gDtvxiIm7+Guq+22Nlt72oJidTnJ76PdAyxRlj7fSDuWNBL/0VbmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sonCD0tr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7038606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7038606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sonCD0tr
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b335eeb340so6077357b3.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:14:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329689; cv=none;
        d=google.com; s=arc-20260327;
        b=kc9QowLZy+epZxoScLJPEiPeJNPke7URLyMH4cI1Vkch57R+blrTcaPIDUWn9RJclv
         sHGvUpOYwyrHzX46O/83+bWDw+5N46JOHpkk8GHdTc/Wml5zv2iNcQRtuMI5Y7N/S1X0
         KcsECkvR4oMzXNbjblhPugcHtc+6Jztt4bZXdg9ooEC/eUJQuWyJNVSZejpIdQwkff+T
         tesG/yXJSe43MO2TFjqAkUWAZqknx6Hte7ACZKYf/bxvYQB6lTxKocHavYfzyGi52MpZ
         V+bSwf1Mvkq2850nnvbFzw858lWJ4hJFZhcXxuVOAIi29ZMgtecH7STXaGJ2AWTqy24i
         5t1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZiFbbRj7dN5Zd+i8GUj1bgVC4ayXqOYfOEYBZblMQpk=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=givhjLMWgGGNJndpupoybp0qQ+k9QG6V9g/WO3cyb1pAfH3UKxJRceLN6NH8AyMYpG
         G32+wOo3iHeC/J8Gx6NqOFazI4PZhdI97I/ldSx7lE6ReHiHrIwANBjItUwc5UCddN4K
         C7et5NOTZhDICWZuEzBV3zNW7tBRWohsSW6g+cAUCL2NSFTpOOxeOCIgxWOJMpm429BC
         LH7Th6MemVcgFazWcMAlLxX35B385hXRYN8U/+Y6w8Fr699XEqtMAkZVlQoELg19SpNh
         vn8HHE9ZlCFiZwnXFmiUgo1ozssfwwGT/Em71gLkrg4nV94FQl74wAg81B6AMQEv5lCv
         sqtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329689; x=1797934489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZiFbbRj7dN5Zd+i8GUj1bgVC4ayXqOYfOEYBZblMQpk=;
        b=sonCD0trDtlg2xZe0C9u88izI4RbpTxEjb3ITkaAgv0JsjtldeXe7t1woNWAHGm8Es
         4lniX6nEycsBOvqKdjStvzJuv6LI/6l8f91X9PDZsQfx2aTT9DQf/oID3g9h/K++l1ba
         JgkWXkXVB3w4Ey5ZV+9xr/8K+rPYLippZJE7In9jW0JdRTHcJLv8pgo3N5DJYwuo3nbo
         T2nDBRxhdhA/PJ7kwrEASh1w7QzSPYCA0OHmjWbhCGseyQFERt26YOevztDX8SyA7Kdp
         8NZ1hMccPQ4z4fJCxa/i73WWuo+Qvrh4CHRiV/dfdkk62NwPjMys7lJBcMAriq3r6Q1/
         0nbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329689; x=1797934489;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZiFbbRj7dN5Zd+i8GUj1bgVC4ayXqOYfOEYBZblMQpk=;
        b=G+0JXdl7Rv2dfpwhstOmKIFBYB9wvLi5A6tBsS+dXttFiUg8mBRLXKo1xFsfJbfhix
         WU3mdAnol7rhuzF3P0qHzcci5/oPS2x74SPepwWGcc4NXW4K62U6zQOXe5e7xUnSg/D7
         KVHkOg1iQ7IpS53GDtURzGXv/1Dyf9WXZRJrgxy201v8tKiG59IXoZjKMOKku5uz7Wwn
         OktZh3U0WsoLBs9U48g+6vor2C1GKnqHP74X4rR2NtVXj+OdS7FTfV9QcR16ZVA2c451
         SpTDNUqb5Sxf+Bqo5YHxqV4G4e/lCEmhaN5cEIapVY9AcqhZzwT4D7y1dGL4B5mQTSyg
         QNcg==
X-Gm-Message-State: AB4q+uG4QLTg2syI4fGoqiad8nsRHRA7Wo6iwLMv4kReKX2jcqnjiX3r
	3aGcf0/KnCleHfcSfIkRui6tQfgfV22ImaiC5dX1kDNit1vsGhpR3Dd6grfPPoUkHjDABdEcEqW
	PFmabH4bVm+fL7wPXn4EktDvpdIpS3AR6FF/k
X-Gm-Gg: AZFdTZd15ZkMO+xk1Sl+16Xv5kdwdOgHitQiRhmiza4U8kZQo5/Takp6ghw3Z6tTLv0
	n19kCuDl5ZX8p0qe6dN0OQD4Qxbynp1EHGenW0lcu2NG6xPb6t/TX7nmc+3QsciSMWpczVGkKsj
	/0eflGcLpaHy3EcObcyed4H7xA3e0EVlGwxNL34OK+buQEQVGTN2pkcFjSWUzh3Edb7HJVWldvo
	DMXAxE6SfU2LIK72+4ODy0rSGliKwlza+3j/+YL6DJY39urx4rOaQDDB4EQ4aG7bPQ/FeouZzdW
	pMfaCRXFZx1o3SoJGry+qANCMPcQDrZ+f1WllITfOHIqvoB5mYJCEwiFv7dDFgXXppGvfd0PqdQ
	ltTCtadehgIptIEhlvR2D9QRolRKQ80p1O4kFBZC46TeS7wbeQXE3lSLiOJ0CUp0hTiHLjrF0K8
	y10yHN0Y6E+mQxKFqHqnrIgI9ayNrSQoVk3WcIe/foe6n5xqnr05JcniT6eXTis0odxs8JEfFZa
	++/BLmLqv/AgbdyIGGgzMYRMOdRFQLOQ0mfDbpDTg==
X-Received: by 2002:a05:690c:e3e4:b0:8b7:aff9:7e4b with SMTP id
 00721157ae682-8b7aff98425mr1430717b3.78.1797329689704; Tue, 15 Dec 2026
 02:14:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:49 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 04:14:21 -0600
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 02:14:20 -0800
In-Reply-To: <sashiko-outbox-269637@kernel.org>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-8-04f79bebed10@gmail.com> <sashiko-outbox-269637@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 02:14:49 -0800
X-Gm-Features: Aa3M54qclsx08o46BoS1PSRVDsS13YR2-EbRS2IA2f7XibLCZVEJ-QYbMlVBw60
Message-ID: <CAKb52USkXjdjzV2_kqOhNj4=1ogUt1nm1U76B3aSxYSxEYxBVg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 8/8] net: dsa: mt7530: add the MT7620
 integrated switch
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Does mt7620_setup() leave priv->ports[port].isolated and
> priv->ports[port].pvid stale across a DSA tree teardown and reprobe?

Thanks. I reset the cached isolation and PVID state during setup.
A full reprobe allocates fresh private data. I also reproduced stale
isolation across bridge leave and join without a reprobe. I split out
a fix to refresh isolation on join and clear it on leave.

> Can taking priv->reg_mutex in mt7620_mib_update() at 50 Hz stall MIB reads
> past the 44 ms CPU-port wraparound window?

The MT7620 counters now use a soft hrtimer and the statistics lock
for MMIO reads, independently of reg_mutex. Polling follows user
links, with a final sample on the last link down. In three successive
3 s windows I saw 0, 150 and 0 callbacks with no link, one link and
no link respectively.

On a WE826-T2 I measured a maximum callback interval of 31.199 ms
during 42 successive FDB dumps of 628 entries each. The CPU port and
frame engine agreed on 240000 frames. The board has two connected
100 Mb/s ports. Longer delays remain possible at higher load.

> Can freeing a VLAN slot without clearing MT7620_VTIM(slot) leave duplicate
> VID entries in hardware?

I now invalidate unused VTIM slots with VID 4095 and publish the VID
after writing the VLAN entry. I checked re-adding VID 200, exhausting
the 15 usable slots and reusing a freed slot for VID 4094.

> Should NET_DSA_MT7530_MMIO also imply MT7620_EPHY alongside
> MEDIATEK_GE_SOC_PHY?

The MMIO switch now implies MEDIATEK_FE_SOC_PHY, the symbol used by
the standalone PHY patch.

Thanks,
Gleb
