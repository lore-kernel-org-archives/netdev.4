Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005119;
	b=c0IkT6qcqfeHlfzlpzNDwYnV6/1Q1ih5IDyJ8wqaeUpJU1k9tK6HPXrCWfETsNZTFxnv
	 UlBEgg7hQFfPfNFfp49YkYWX+yHUkTTG+8aIhpei6paA06gomsqSqH1l6LkTcNAhZsPxm
	 hvH859T6YjcJi3B8OHAu894LjmYgaMppdVJ7hughIqbhqI4k9AjoeyHYMNMXC8iIwYUfi
	 ckx4b/vq276Zhoj9Sz+VrSiXbyYn/wxVKTNJ07t4LPkUnlPwgxnAtRj2ZVehcsZ1ITOYR
	 kD/i3Ulcz8dgCbW6Dle0EJdk4IXkVPhFS91tnSpL7AURT4rP7et/EohEf2+uavagQTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
	b=sGDLhPVd+3VPkU5LZ/OlIWNIUysMcNQdmGS6gi1mUiBfm9HkqfGQOJ9Y1EFLcdatMUXs
	 YX05iCfcOsDoreIf1vvzfR70CLzxPSsOjqu+HiASNI/nxFKr08YHxFIGr/ODX//ZT/F1n
	 4MKPV/n3JfcgAzLVoBkRLfdk8klUhBnehHgipvPdTrJET6p53qbryarPNsNn96XyQvz3Q
	 gqoe4y9dS2aBgG3OV+TsrfdxyqaOMuqN8ZqMFhmiULXnD35Avb9pfcf157je/eSg4+CsA
	 MDMFHb5yXL4vOiuX4DDfpf8I0ShF6Q4C6FzShzmIeFrTC3exb+js5NizRWIjO6nT2KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFGmdVZn;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72154606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 05:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72154606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFGmdVZn
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so966600a91.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005119; x=1798609919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
        b=bFGmdVZnx7FSn6d1Eqv8hAqNo3dZgXIAYp/Bm2X7z0UFTrNI9KpXAQTYUDWcmrmfmn
         tAOkeJPdVDTtgAK+t+5co+Fsjodz2Bef4gblXIOl1gbzujozTbSHBdTTc/mt9Ecu483i
         ptQEMG43hL/6B8XY9i0Fm9j4b6cjSAJtbtOGTBgxZ4XpEvTDV566nNAdY0lSpwqnPa+/
         Ywbw0oRVgcVYGJoIATxoK07rx7sgXLSq4G/Qe95bFVo9XAst5/Lp0ZWV+xjKolrt0pGv
         drLvw70JyaescFpWBaFT3d5FW0097foQM85Ke2B4F7VHmbJYfXVzBHDzTQFPzp1tIov5
         Pr8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005119; x=1798609919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
        b=bmRe29/SZUmMbn2gQxcIU8Tm6EbkifUR0YHlCYrh+P2FF7y0G1PkFkPgUCAa/wh2Dx
         GnIJRoePglhizm1oIuLPUQInXkBETWQFKxM23/fGRAaM+oR5LBEcaQCpEsdJ50hzC1lf
         8DSONiRPtCKOnVtTKXO4ieGcLr8ktCNlBQv9cYTYi7amEu6dQeLmVMherFaQ3111vuvC
         gpYi9kOisGZtV+5ST9RYBzo+zQoz8nvwmq07uYj+2Y1bHRyNNY6XRpoBFEHJhy144ZpC
         TIQraiXz/byw6dyB+bx0R7jMv0jghgOyYC0gkd8TRip3p7NFD63VV/TD3gInT5wfPzxy
         Wncw==
X-Forwarded-Encrypted: i=1; AL+hErE4XRRrxHO1evEoljBKPYccMOkW0lDhvelWFp+EiU7ds39BNRpkTfpei0I2e6lM9nnLBvYdsXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKLSyNSStEmTWcSV0wFmxw3QxCO3NvZIlEc+OGHuvHSLGiEl8W
	SJdLCtzzp3uc9xU85lHCtjajjY5Q35oYDrV4Rz0FTBhrTKylzyaD8l2y
X-Gm-Gg: AZFdTZc1itgmSyrDSCbndq6iDCJ4HNE3xwlPLBGxkASiR2SuJXk4cy1TQhDywapsih1
	FUtyZ9OUMXd7Xwed2Djm71GwBSONkfd7qNev2vGpcavk5Bz75Wnr7edhJu/X/R6GYnZD7nJez4t
	0ndefZZwwYWaBa3T33b9nC+XdwnaB0qeVImVnvQ/qetmBmJTAN+YpsLdtL5A1bvhM0r3XU2wmrW
	Wd1zvx9cjTMsh6FF9k3UWu0pKvUhNnVWn1/MdqJCHMC43UxXm/KhyTwTKlMcumBDfx1QSyPmfVR
	UkpxclXOPOPXZYFONYVcC+j7y9aARusAi9FRllCNfm8cYs8X0N6bUMh2GUN74X3tocsTCANnZKE
	OH6zhdJ69NgZSaB7afJj7nUvZ20oMpXGL8Wm8kTNAVDyLAI1Bogtz2dflfP6d9yqIFEIIRL2GVn
	qqGp5MoNF+v+qbKJ4ULdLDUn47T9jBviTzdWW760w3cz0gMc0ThIb+JYJmPEhocvAuV9kl1KGca
	x/cthCLDJKpQ3ARgA06d7vabZeBlWOdAUperz3o82cf8JYT6N8rZnYQd6pA58cN74x+s5H60+Sa
	RYoNFPnBvtiKUkvddFu5sXRFWXGC0kSD2Iqo4xyFlef+vZhJcUZhl/8eoa1saQ==
X-Received: by 2002:a17:90b:3ec7:b0:3bb:98f3:ddda with SMTP id 98e67ed59e1d1-3bbbb7d41b4mr3739444a91.44.1798005118651;
        Tue, 22 Dec 2026 21:51:58 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm3713107a91.11.2026.12.22.21.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:51:58 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] inet: frags: charge reassembly queues to the netns memory cgroup
Date: Wed, 23 Dec 2026 13:51:37 +0800
Message-ID: <20261223055137.2751746-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.256c4de5afa9@google.com>
References: <20261213081138.2237272-1-flashhhhha@gmail.com> <179746647810.3147.4254481929577127743@kernel.org> <willemb.256c4de5afa9@google.com>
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

On Sat, Dec 19, 2026 at 03:48:02PM -0500, Willem de Bruijn wrote:
> Both medium points look valid.
>
> The series also does not apply to net-next currently.
>
> Please address or respond to these medium comments and rebase.

Agreed on both.  They have the same cause: the queues are allocated
because packets arrive, so they are charged in softirq to a cgroup that
did not send them and cannot reclaim them.  A GFP_NOWAIT charge then
drops fragments for a container that sits at memory.max with page
cache, and whoever created the netns pays for its traffic.

The problem I set out to fix is narrower: the owner of a user namespace
can raise ipfrag_high_thresh, ip6frag_high_thresh and
nf_conntrack_frag6_high_thresh without an upper bound.  Instead of
charging the queues, v2 would not let a netns owned by a non-initial
user namespace set these above the current init_net values.  Such a
netns could still lower them, or raise them up to the host's values,
and could still hold that much outside of its memory cgroup, as it can
today with the defaults.  6LoWPAN already does not expose its
thresholds to such a netns.

This partly goes back on 52a773d645e9 ("net: Export ip fragment sysctl
to unprivileged users") and 18dcbe12fe9f ("ipv6: export ip6 fragments
sysctl to unprivileged users"): writes above the cap would fail with
EINVAL.  Would that be acceptable?  If you would rather keep the memcg
charge, I could charge only the queues of a netns whose thresholds are
above the init_net values.  That avoids both points with the default
settings, but needs to track per fragment what was charged.

The patch still applies to net-next as of 73726e7bf8e6; the contest
failure was a conflict with the pending net patches of 13 Dec.  Either
way, v2 will be based on net-next after it reopens.

Thanks,
Yingjie
