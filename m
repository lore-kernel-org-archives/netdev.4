Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011738;
	b=2Y71939FN0uw6Gjn9wBNGelbuZfHj1gFlf4fP1rRDmQ5/i3ZyXnCCKJyjuBc3RKa8MAu
	 Ed2umjZZ5/MskuDBF0gn2MYb0zL1EcX0aCToSbbzu4L4ZASwWCj+WTa/5V244+dTUS9ox
	 0Zm5Qqui7Se/EZ2pT9R/NZ323hjb+gMm7zMJffMjRoyhRgHQ8SXcTR7d6QbFzAMolWFXa
	 J3soZdvwxitcZIWsvNkEKY8Nyf5boIq5JSWUpTtqP6KUrtu7RqxuSG1D9NePEuzBViFFX
	 6vDFyfo1md5KndsKGHzzTE+fCU2FELixCvbx2gd5fcrQbeIjVpX6F3XR27isMCVSBHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ze9wKb2VKas6ffmcjmYUq6OL+RLrs22VEGaCYWaRW3w=;
	b=EbAFWxwwyQMZgKXUVvRGGWzOGnFJNr5aSIfPX7mhqM0fZpXgNkxuJ2j+gPkmYQvMad7v
	 rn622DPX6C9SCLHsymVWZ1MEeUvClBEvrd/CaqHEJxY1l8VBmr1ypRtkTI4Int3iCiLZk
	 YUrgS4VaLasgB2HS+Dj8UJC5YsATptiWaTWFWfU0qPr2MZQQY7YcaXugb6FcifbRKp9vW
	 aH8Mtdivf9asBr+6dkI5T9ZGWvIYb9KpIxDJdxAdzhryABxcW3kTgLROELEJ2XWT6KG2d
	 PJG8uHoTQ8PGuc1aHy0oCKWz5NcJllYsUvxR36J+/hVg/Gb+2+FWVV+f5Tkqo0/H/AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PDB/NBCN";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FD8606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95FD8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDB/NBCN
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so1899504c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011738; x=1798616538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ze9wKb2VKas6ffmcjmYUq6OL+RLrs22VEGaCYWaRW3w=;
        b=PDB/NBCNbcEYDISa0d+Inq4sMPjNSmMqcPCGWuhwG8Jsryf0OlUyf7Oxf8zWBLZ/qM
         +St90haX4lS0Cx5oN/cm9xJyZIDlPQMqTgtj+xoK5n5EClz5prJ5mjcyFZcnPp8GrzrI
         LB2sBmSml5Fuk3+xfJ5ftR0cgIIfjEd1TeoPVtqEWko2lNASlfrtiW0bnpM7zui/1Ssc
         H3hcXlU779VyHNlMgJgMG/5KyB+tCqx+mh4Fqdr1Vl24cDsYZvXFoPElxbms2BoYMgj9
         jbcxQJEFU2OiXEca57znE+cWYwKfiJmJdMA/3xWlKadYbG6d09mYTS4efeka6HjKxTza
         5HAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011738; x=1798616538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ze9wKb2VKas6ffmcjmYUq6OL+RLrs22VEGaCYWaRW3w=;
        b=BxVxKAdK2E1Fmfydy8gx10BVdtvo2SwYgzqu/KtT7z6RV+7cg8Rgz9TPqgCXiifUD0
         LSdt81oSitWGlrO2O+NkOrSYFy3vOC8V6h6XYj3D/CbYGsf2xrp29MCoVukTtmz12+k6
         qyY5crp4l7hR1qd0SaJUgdSAqmpaxavIy6b9wLq2M497dcKqFaxcReuWoGjKjBpxpI8l
         ooHP4Nre7Qoz/tv8RhhpORESd5fXBhl/hANTIOzBhIk9YEz7M+OUtraUTuASiQNtxf8S
         iJkU54leV0OjGXl0km9T9o0dLPyRbfi3zWOE0pSE2czg+FNW/FRcrsPwU5aOde5uMABQ
         5M5w==
X-Gm-Message-State: AB4q+uFFXhNfPVgOOIm9RbEhW8lm4pG35Lue4ZrdKAM0GkZzyo5hGwel
	5DKiP7dGKdNUtKtoXDJZx3pZ9wcQKSpE7khWxbvvYXRijXeKwIzPE1Bi
X-Gm-Gg: AZFdTZdBS2UMYkVNFm/C7bmskbMhaQwdh1Mbzqq0lxf4XeugDgShY/2SaBHEtgfaltU
	x06bCP0uhZcsYvcWFoVkF03CV9BZJUohcIvvPA5DlPBjSOivelxRwdamHiSvQzuX2BF4x11Y1MO
	LLJNN4AgxI0ckv54g/lE1RSXpcm0JgYFljRSB6OIXdy5fAdX0ix4KJLZWAu4ZpmrXkCpRmXIeEN
	IoKH92Gvtg/LjT5xHOQIBGbueruvo6k2lpOp01YCW/Ayo2B0AFDjvSA3rbbZ+lzAPAVKxpr5Qv5
	nU8NCewItqkpYAzn/+MWv4gdhFf+M4hFQ6bWR/72p/FNJCe+IdN7goKF/78oPA+kYaRX6iZtlQP
	XgQJ/aymGyrA1sEXiwHMbj1GmaJzKy+vlSR61yHyWLAtmQ9mhJXNR2EfdSGc4+K8sncPqLzbPqw
	KJAtthQoSA1Dkoyb/M+kl0MqMQlOox+xoxQ66AOcz3Ho9f2hPwa4TgKpkutu93bwx71kwggb85n
	v3b+rGxrgmxes1955FogseJvnprTq2bFHcxiAHcVM7DOyYRAUGZ489CysstST6W3Y96KWjz9HTY
	+Sifdmx+PkVlUJTBrDqXKALsmP4UdNZgs+ALU/EGe/YozW7RAoxP0MJ2GqJRhDK0bZfHVGsOf7M
	eAYOnAPoBKl1qFMZaeWZE6EteHPAw1WXD
X-Received: by 2002:a05:7022:281:20b0:1c3:4d6e:973f with SMTP id a92af1059eb24-1c9b5ed8760mr4071998c88.10.1798011737446;
        Tue, 22 Dec 2026 23:42:17 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([117.20.155.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm39509514c88.7.2026.12.22.23.42.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 23:42:16 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: wangliang.w@bytedance.com
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	idosch@nvidia.com
Subject: Re: [PATCH net v9 0/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Wed, 23 Dec 2026 15:42:01 +0800
Message-ID: <20261223074201.24400-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223073441.95146-1-wangliang.w@bytedance.com>
References: <20261223040634.68930-1-ilskdw@gmail.com> <20261223073441.95146-1-wangliang.w@bytedance.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Wang Liang,

Thanks for testing the via cases and for holding v3. One series works
for me.

> We should validate the refill window and agree with the
> maintainers whether to address cache lifetime in this series or as a
> focused follow-up to the narrower migration fix.

You are right that v9 does not close that window: a transmit that copied
the old address before the reset can still cache the old route in a
later jiffy. vxlan_fdb_replace() has the same window, so it is not
specific to snooping. I would do it as a follow-up:

- v9 goes to net. It fixes the case where every move keeps the stale
  route, and it adds no allocation to the receive path.
- Your RCU replacement goes to net-next on top of it, once net-next is
  open, and covers vxlan_snoop() and vxlan_fdb_replace() together. A
  test that forces the interleaving would fit there. I am happy to
  review and test it.

> I can contribute the scoped
> interface migration, settled-notification, CPU/SKIP/DAD, and concurrent
> traffic checks.

Please do. My selftest already disables DAD and skips when the setup
fails, but it does not cover the other checks. Could you send them as a
patch on top of test_vxlan_snoop_move.sh? If v9 needs another version, I
can carry that patch in the series with you as the author.

If v9 looks right to you, a Reviewed-by or Tested-by would help.

Paolo, Jakub, does this split work for you?

(Adding Ido, whom I missed on Cc.)
