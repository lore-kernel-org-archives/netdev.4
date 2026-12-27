Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348461;
	b=duX/NmYLkhnuOT953lS6nZ+ifuSvO+M3ZJdE5XNHsySgaroticlwA7fdBQtuVg2hAT/b
	 9JasQZx7bTluNITtuhP66MNHZj3hnp0b8SFvaCAyggJNVjXjdH9ou3YWtRo0lLxnPD680
	 +QzJVZ0qhNWIhJEsHoPbckk60mst6YWLXeK4FM9XjdfArvms2rm5bFPgkdqm3ce3CZf5O
	 CvrllD4kYHMa170Nm6ld+vfRaaKfZWCWqPsnVrYdPVBIuRlbiPMqmLcdbI6bRFNniKXEd
	 NWzOd/QBk+GyWeL+8bvIx9NKXvZctAtk7fUeB+lfb27dWCDSyFIa5co6j4OpV0X+4Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PZSRkiAC5JvmdfESdtPxsQmnRSgL+UQpzmA4IE/Dbfc=;
	b=0tc88guw9lEE9NfL3D6QvNH0Sgww0hNGsXFmKHaJsLKiP3lJDd0JA5LQpuRf0s67xjR0
	 DoERUS39ar52FpcQd2HZO5lPJ5FcMlGcXPyxR4F5nbqTHFwOsxIAtEPaPPxEe9mwUN3yN
	 psyVINN8C0U5/KOdhcRc0SV7yWPxlKZgKvMZKYYpG61lILrd2Z8l1nm7VC5QcafrqiCP7
	 wQxp7o9J8HToGduIebhZKvppjDz3tPnet/TMWvXGflSD8E+zg3Xd6/UJuCBzu+DANscDg
	 D0U4yFfaRTjrVOPUOXiiTS6gm+h50CwmVTg4s9nB6flt7te2p7rxYoPe9hNkcOAEVCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DIb/uFiZ";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE63606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 05:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIb/uFiZ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f76f7542edso31504585ad.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 21:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798348460; x=1798953260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PZSRkiAC5JvmdfESdtPxsQmnRSgL+UQpzmA4IE/Dbfc=;
        b=DIb/uFiZmQE6FcSwBUcWkDb9CNSQR2O+NXmOhHhVEnQQmTru3FnWppP2hYx5hVYL3i
         XV700J7a8TNFF3IwDeSQ6gw2qZGXoP5A+44Mlq3ifoGmtpnEXkxgWPURRL6pQLClUCOJ
         1ZZ9vN0kn9z4XXxWzcEfoVnXh/gV7b7mDa72Qcz/qpOuYcoYRkeDFS61PP+pRcgMki+c
         qd8Zi0Sb4ofImeazxLli5Rjldu7AHZrCcQ7ilB+nqLoSEUA3uaIq+8AsYV4vsDmUT+Qt
         D94A9w4X4KOlvjNuAFOiBnQjXyEuDflZrR/JMZSlC5unFSs4lnGaeliixWdzAYiuCnJ4
         tg+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348460; x=1798953260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PZSRkiAC5JvmdfESdtPxsQmnRSgL+UQpzmA4IE/Dbfc=;
        b=WXu+WphJ42Hd1sEW2vtANCeJm2UP14B9Wz6maXqI1cS/wXZ5yD4vAkD6cfBEKoFEzj
         7/blRUsbRDDxXVAc+ibxR1a8WXFmfj6pE3u1wli3wEMyu41GtO0soSDOaRPfXpK6cxB9
         JN7x3rpDQ9pahgsyLqs3rCz6FVzDYFjQNEWahwELdE6WL4AkGUOBfapCqgfy0jHF7q6E
         hXruAhBWRm8tYC+EBvvYUxt2w5FW7lLSPwqx2SNewgHipsfPOoIykFM8dasOIOQwEvQM
         ERwTR9kMNw6RXp5j+1oIIzENvlrRBkfgzNS5c0TfGVgXmyPUbsqb1Rd7xrXxDrRYxsVK
         iWRg==
X-Gm-Message-State: AB4q+uF8buOGQ5IlmVW7PZhII0KpUnyUmrFchunkFhFpbr5W2R4kLxC0
	w8xgMOeyYu7fuKQF1cHFVAoxdeSEY0VLrnQu32eMBJmkpm5RykKVGqPN
X-Gm-Gg: AZFdTZd28Vx/rnahoNxW9JuSTmj3LnRLZElVDao5E8d2qzKk2O4AU9Bb7VEau+fQgBb
	2ZanRB8F9C8vxA+8Sw6wS2sRARt7BjXXYpVooPKgAK1/Aqr/YmfoclYqJS3LAVBVUWGHp43Ev4x
	4xPIaakNNIbezRMOqkWeSIbxfdLUtM+4o6ZWam7KgJh1f2LpVyOFHQ01sf4TfQ84be7JhRfnimV
	pqhLTYeaqwaHPvXHivFHye3o6Mf3+0uLrWzTNQfxu+dHc+s2FK0eLULNnVUTTXZeMofMhaiC+fb
	LyOjrL0a0ur5eycSeBEd0a/AYIrmJE2KoxP8fAlQp0xKxh8MKeiL7ECo0e2v0bn6tRA4lauxMoi
	Baitu9uVeUAFZyhZLv7p3bvDcW0DJmbjnRfKqgg4MUDM2Fc+NwkK3QkV07j79rg+uJ0UgX+0H9A
	Hc7Bdtb2Tl+pGKMH3TGPgX5iO6cxpxDCXZSUWI3cpgmgKpC7FmEj3l4wWNFvy0rKBk8CmM4ZYmk
	9Htjs3xqKMcrf5CGlTT164dFsy/vgCqGeO0eS95I1G/AkIKwkccqxTOU6xJWzSQ0BAP6u7ibcIN
	cfE8njM5QugUqVAYY1atnZm12nAwt0bNN093is5NJpCsS56RS5scusSLIWebDn4aUTkU5Q3fJy5
	UztjrQvBaZIXuLML6ZCCrRLRGU+lFuucYBiM=
X-Received: by 2002:a17:903:9cc:b0:2f0:56b8:e75f with SMTP id d9443c01a7336-2f7723206c3mr172717885ad.29.1798348459921;
        Sat, 26 Dec 2026 21:14:19 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([223.119.20.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm103759295ad.44.2026.12.26.21.14.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 21:14:19 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev-bot+sashiko@kernel.org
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
	idosch@nvidia.com,
	wangliang.w@bytedance.com
Subject: Re: [PATCH net v9 2/2] selftests: net: add a test for vxlan snooping moving a MAC
Date: Sun, 27 Dec 2026 13:14:04 +0800
Message-ID: <20261227051404.67384-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179834534396.179043.3040583475946831706@kernel.org>
References: <20261223040634.68930-3-ilskdw@gmail.com> <179834534396.179043.3040583475946831706@kernel.org>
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

> [Severity: High]
> This question is about the fix that this test covers

Answered on patch 1.

> [Severity: Low]
> Could these skips say why the test was skipped?

Yes, v10 gives a reason for each of them.

> [Severity: Low]
> What happens here if the lowest allowed CPU is offline?

The test fails instead of skipping. Wang Liang's patch, which v10
includes, picks a CPU that is both allowed and online.

> [Severity: Low]
> Should the script check that ping and bridge are installed before calling
> tests_run?

Yes, v10 uses require_command for both.
