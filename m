Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303930;
	b=AeT0U6SnP1KDEnzquTrJIZZOa3nsLHqYVfmUWuJxeMGqsWaJGnqlBV+HpgP0YlTlghpA
	 NZNQZTDMv0D0QMmUx+HK76Bbb4SKsNcCBeJ5NF8zKHui69AQUXakWnEk1LNQyHovp1MZj
	 4j8wRarUYIm76desyRGh5FGIwgB2hfNCa5C1K8xfezYDZ2JGM0TOxMJGSg2aSBY0jj66B
	 zpMEfVSauZN8x6cEuuKCJmUGq6SxqXDnIc9cSuKT02KWT+Z4lyZU26TkfSqJv6yh7XvqY
	 /yp4lY2EoYkPcBgdUwe8ZaE/fm9d/sTZgmg3GIWkWJ9rTnqjFmVBWqBBTW6v/qpqQBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=6L11npQGZPhi0laAQO4Gw865tM+/AgYs8rkERw7ybFY=;
	b=qJtE+rYX/smC7vRnkJDcn+8dyuWUBKcmMR+hS4ywH4SlEgdgOt+0q0Rr+1oNpfWZiWN4
	 MnjuUKiWytEXkmAhB67BZC03Iz/+p15ima3UZ55dgiWzpmO8NKR+O6m7O4/VbYYNED1uR
	 dTkdeB0jbCVUiI66w8NhNfhgcYZcK3Xz7JAiCV0YL80l7OjzD1JmgtkfgU9TuS3CQJTCZ
	 WU130IxgAWC3r6QWs0dPQ7y3iF+BizV6mrFnsoZlHXskeEWb/MfH3dhEfJPr4rgW3S5+d
	 4efQUU+2oNUuTw4fqCkCA1GvYEnJDIIzI90cUN0WYDy+Y+nJOlrgtDMMwyD51v9X36A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2jZJ0gm;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B66E606A327
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 03:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B66E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2jZJ0gm
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-560292028e5so1459381cf.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 19:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797303929; x=1797908729; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to:from
         :message-id:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6L11npQGZPhi0laAQO4Gw865tM+/AgYs8rkERw7ybFY=;
        b=C2jZJ0gmYt2BoIZ/0Fl6HkBdB4BTY9lHmRgjKg1yMm1IJfF59sKx+6YcE27eyW0fqE
         e66qSY2aKjzG3AGa1JJJHeYEdVrFh+1mlJUNwct/zthfoSwR6ZHaZOzTCHygMLoVl+hA
         x/T81NqG01I63SZ8f7od1GixKB68qz+0wHcqruE5qVkmqJ5hdbv4asyhLHSJ3/8Ke0Ox
         V3z2vsHmHbsqEmpnl3H0pQbo2QxpoxMwwQPydF5uoBpBRRSFS9rVFrfox7EnoBqjrQi3
         PEh/2kTyn2VS56AoWhjfuJKFVrPktRQNLeFEt9Ziot+K7vkGAVy2rrsbsZmdsScCvxCz
         VPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303929; x=1797908729;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to:from
         :message-id:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6L11npQGZPhi0laAQO4Gw865tM+/AgYs8rkERw7ybFY=;
        b=dCdA8Ygc2Ot4wpHlt2ODyUF9IGgVhkXbvVyMC1ECNgOw9a+V9ziXCdDJStWpOdJWIs
         3945h710SQPxw9ZrAuCTkFQ4AujMh1tyIkEBSJNl9sasiAeogV+i/nMCtFdSfzcwkj7J
         uoJ86GKVTb/A1QdJOvW2o4lVfFtsydJY6lLBJF4g8AsknDXw6CqN23TVjmrR9/rKBSfh
         YHATUW+5hHF4uo4rqlahQD5izcaH4h842Yv+e+MUgOSJ714Ygv4X6Ott32IVtn3LbVRH
         Fr0VOSO1O3TRQGGMGqRdux/eb+TGVwUencfaiiHYZ3Run0xUDXtb4qLTFcGWWE+NsvFA
         RwPA==
X-Forwarded-Encrypted: i=1; AL+hErEsXiMEk9wLkdb/R4FPm0ohDKOFkMTx+RCL7mFEhlj4oC7hIBgp8jx0fcCrQyZsl6vvo3MUvCw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NTbbt+D7Ez0ksmM/zo86g/EaMVJDLnCFlmwDfyE6as43Q5qKp
	7MkTF2x/2ydILYMwLUXR6XjiBm0a2itKyvt4KpY5P22MrZzLrg5OkiqG
X-Gm-Gg: AZFdTZcyJnz8ulC9sXJz2AoBKhiS3Nwz1dvwBzj7yT2l3xROWHO2n7LZCV7OpnXhapx
	oy9BuexEttfob/KHVjc3q8MFsbr0o7N35KhBoXSktTmuUuiUDUqkUO2f+pl/6+fNKcBPo7sV4ov
	FeHDamYbRhjr82X7u68X8qtmiHEqdxqWEZ55QatI7UjJapj/Wwn1D8u/yFN2YeE3m2EK5rHGkOb
	lzzWo8Y6wwqc8Lyk+97+FKAR0VtsrM/BwVRoyc89pfQdavv3LaEeioMNyYaBXAz5BXIWOGuQ62A
	uyArz97gjyhoLeVIy0Ej5ofvWtjaDCqbb9uGog3zpap4bV0FDKWn1AvV+qDHWk/RLasiPVrnizS
	OVX9Z0GqPjlp1Oc3YMULWAlgXb8vBFsFuY1WJUsnhCI6rcnvApVTJz0iQEOI8Y3+JB2v+BdCvk0
	xlvWDx4vQ/ky1uFPGijrC2BbMzgup+k2hma/SSgvenmTT6bIPslyWNnetOu8iKc/7ezieeBCu/8
	mUolXZ0wslkXpmKxWCKtm7JaVDgFBjD75U3sQXgAHmtnp261V7OF5O5VSjBIFNXky4Rnn9sUJzc
	6AM8uEXnev00ZMaU58nU2RSUJUs07YapJU/VtFwqtbSW8gHGHIgoYdSbCdRQiDpUrfsmhCU6/UU
	yHyf7
X-Received: by 2002:a05:622a:3d4:b0:55d:846e:5bf5 with SMTP id d75a77b69052e-55eab59adeamr165051741cf.38.1797303929032;
        Mon, 14 Dec 2026 19:05:29 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603319833asm1356841cf.24.2026.12.14.19.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:05:28 -0800 (PST)
Date: Tue, 15 Dec 2026 06:05:25 +0300
Message-ID: <4b3aaa053f1de8dbae8bcaf1e4f00bbc.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Hyunjun Kim <rlaguswns901@gmail.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v3] net: mctp: propagate local route creation errors
In-Reply-To: <20261211140139.10887-1-rlaguswns901@gmail.com>
References: <20261211140139.10887-1-rlaguswns901@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Hyunjun,

On 4ec72f133408 (v7.4-rc6+), I reproduced the case Sashiko mentioned
on v2 where two devices share a local EID, using two TUN devices
(ARPHRD_NONE) in the same MCTP net:

  RTM_NEWADDR dev0 eid 9 -> 0, local routes for eid 9: 1
  RTM_NEWADDR dev1 eid 9 -> 0, local routes for eid 9: 1
  RTM_DELADDR dev1 eid 9 -> 0, local routes for eid 9: 0

dev0 still has EID 9 in its address list, but its RTN_LOCAL route is gone.
mctp_route_remove_local() calls mctp_route_remove(net, mdev->net, 9, 0,
RTN_LOCAL), which matches on netid, EID range and type only and never checks
rt->dev.

The same can happen without assigning the EID on two devices in the same
net: add EID 22 to dev0 in net 1 and to dev1 in net 2, then move dev1 to
net 1 with IFLA_MCTP_NET=1 via RTM_SETLINK. mctp_route_netid() reads the
current value of rt->dev->net, so both local routes now match net 1 (two
local routes were visible in RTM_GETROUTE) and RTM_DELADDR on dev1 removed
both.

The -EEXIST carve-out also covers a conflicting RTN_UNICAST route for
[X, X]: RTM_NEWADDR X returns success, no RTN_LOCAL route is published, and
traffic to X is routed out instead of delivered locally. In that case, the
address is installed and an RTM_NEWADDR notification is sent, but no local
route is published.

Note that shared local EIDs may be in use today: mctp_dev_saddr() picks the
egress interface's dev->addrs[0] as the source EID, so a multi-bus host that
uses one local EID across interfaces in the same net currently adds that EID
to each device. Returning -EEXIST from RTM_NEWADDR would therefore be a UAPI
behaviour change to weigh.

If shared local EIDs on several devices in one net are intended, I think
removal and teardown need the same rule: either keep or re-home the
RTN_LOCAL route while another mdev in the same network still owns the EID
(in mctp_route_remove_local() and mctp_route_remove_dev()), or give each
device its own RTN_LOCAL route and match rt->dev on removal. Without that,
removing or unregistering the device that owns the route leaves another
device holding the EID with no local route. If duplicate local EIDs should
instead be rejected, RTM_NEWADDR should return -EEXIST before installing
the address or sending a notification.

I don't have a patch in flight, just the reproducer and analysis.
Please feel free to fold any of it into the series.

Thanks,
Nikolai
