Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037268;
	b=NiwyR/GCqYNb3iUi12p9Xsx4/KtwlbHal+c8/IcBmTdGUe62BubHEjs7iZXrLMmrQoX/
	 3MPX0sFKDy0ryMHCm8RapY/BpAgtGFT78d3cxRT4UUp8CieXGegSMTGXjnkrZWiZFAxg2
	 Lgq/tmxITHvshCkU5Qmdv341DFNsY4KfnnyDksW+x6b6c/26ZviiooA39iU9fbkYQcNpx
	 sADs+MHHXSYlUROCHwQhR57AI6Y+nxbmyr/spVTBek2IKI/mq9dG8wncR5zit7m1t+D4K
	 3psk5atzz0ZAcTRIB15bqectnsOQSj87mJMmjLyl5J3PGlMYPYkh9GKQSJ+1oKRNdsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yD35bGpmCCgu/HLogIKGUw3I4XE9qUTJUY2+/2+nDCY=;
	b=xbA1zLwDSItfOA2WqJrEfmP6MpHpy6Azc/z7jcUB3Gi1iPek2UNmL4WWRdzCMmax6JP9
	 62GRoto7olcIPStQk967SZctJxNfYOSIEInP1vEJB+qSDtLa+SQGLLoKs9LLGh5lKWo99
	 mo8CVSMsFHyspFdVID0RJOYc+wQ28P53eawMviAtsrRBOAO9c1p2lZXMUPuG/02Jw6Cao
	 6gSmicOBIZLCRSiXzzKgCz50nJDi6/OL7/pqFlPB7Wgor9FO8qOZ1vm7WNTQQamfbSqaw
	 GshkA/MzV2efLZ2fntKOUZ8vLblv1fUobkVJrIow8dvy3gf/n/KkDu4U0ZqGFx4QbCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQkumWtK;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A58606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQkumWtK
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387609bc451so1120446eec.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037267; x=1797642067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yD35bGpmCCgu/HLogIKGUw3I4XE9qUTJUY2+/2+nDCY=;
        b=yQkumWtKiEkssClu6IS2P7Wlqkv731mOYC/lxPeW0DGr4/7e23VaQC9nghzWamOUCS
         3PB/t6gc9Cs0IMCmkoCjuhVuD6xFC6U+xewqOukIheNBW0eNip4ALebtRekRiWO/gJ34
         U+8xu5805yog8c6bUC3arv30SvlGi+kYiFhYgbTYZNGdlW0JmFittF5bsu93UQR9l7+X
         3Z8/+DJz+njhnCCHDp0fsd+3qjvalEB1599WcZyXdtalGXMAIiCkPXLHTBGGmRCi6B5z
         SD76RmUnM8gNGBRGY3VeCIKQEkRK1dCKsaUW8rHD+6hzHapec+XrhdyNzBMIyzxNEPON
         Gukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037267; x=1797642067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yD35bGpmCCgu/HLogIKGUw3I4XE9qUTJUY2+/2+nDCY=;
        b=g7nOnCHtx3EqnuBNXgoxayx4DJdxNxDF/qTFikwvTizxjy6us43jmD9ZPN9lDmJHTj
         g/f6CkL+Shnt4FB+zHfI+m8Th0/5QXsHGO74HOoFHZo8vrHBkUDp4Uqdaa/5ZM0r7Dm6
         lWT8w5HBe0F9ZLq9omy8vAuMkiFMstCzKFyyw8EW75qsX7U7II06iQVA06YFF1qDnyqn
         jKp6AtCfdGKx6DhkUJUijxEsD9OSwdR952GcngAgvyLqa0+I24PRXmeeBZmdhXAHAEWu
         /zgWfjRsBHGdZ+QBIOH+A2e6YnkAwKUqmLZFSJSBeojcXaIG8T0iZ5C77LNI6rKMN4GH
         UqMQ==
X-Forwarded-Encrypted: i=1; AL+hErHKQSoeb1X+p+wLYh4qqw10Jk0cgRi89G/iw2knMW0/fcwVBUJr+qQaBxamDcdl70h6C062Kg8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9knLRRubSzgX5MjJ65azHG/a6I8OgwlHSBCyYLThjolx4LVotJ
	iAZrOsEBt5Y6kJEC4C62Ubqg9ERVnyd3IQ79j7zLQ6+ocBz+RNRZVitl
X-Gm-Gg: AZFdTZeUDSC+DbhuBwtqb1Q1Ub+WbXUH3K/w3fWCSjFakZUwVsgx8U1SNwEDFUSzvw9
	ovqMsq7ZWf8jjjT3UfjY3x0Jqtwh5rykStYKkuX0FJ7kFbO7zY2AJQIWFW4e/n9lUACYKCCZXEe
	jQY49mq6eAVkM5G3F/v6zMOekV9r/YzVhblZOY96jWBvH44y/HS9pffbpEH0neu7+2o7coDP1HF
	BktkypZ6Nadz7YtnVlrE2H26QNBcooCLQvrTRSMUVPxNipukocrntD5HndyjyhyckV76yH9/vua
	5TE5z/B13qBFWaR/62szni60BhuRk01F4KeKcQ/sl+kJrmpxMU3XMQAY/g57KSL2UOn5k1nVpy1
	DLItocEnNqy1+pkILJlGgSFiM04Dvy5jz6KZDepRa+JjYfo/DqLfwAF7OrDaOou0RQeBJwSb2ud
	hPSzx80agkRQfUVLKxQO4/bNaN8jxAg4GgFJeQ5oSlhHcwKr26aopqfWWfXRXy/tv0vVSOrsBbC
	+Lm5w8Zs1OFiNSoA1jMqcwym80CoM/qsKP/51BGiTf0eQfUHKOfVahYZAbEfmJ+X6MAK0CYBTcR
	Gbj1yDjWsCCmF92P47fDoVV+bG8WukZD6f6l3hvJzvMBqtxU2AiTOfS+DggNDObOJ0v/9Iv5VE/
	QAlOKx3Z7i6UQH0WNiKCfmic=
X-Received: by 2002:a05:7300:f40c:b0:386:ab85:a011 with SMTP id 5a478bee46e88-389f49738cbmr470917eec.27.1797037267014;
        Fri, 11 Dec 2026 17:01:07 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm1130183eec.3.2026.12.11.17.01.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:06 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: koralilgun@gmail.com
Cc: jiri@resnulli.us,
	razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vladimir.oltean@nxp.com,
	ioana.ciornei@nxp.com,
	andrew+netdev@lunn.ch,
	daniel.machon@microchip.com,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v4 1/4] rocker: fail the bridge join when the offload fails
Date: Fri, 11 Dec 2026 17:01:04 -0800
Message-ID: <20261212010104.3569496-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179695299353.3148.10132850497569049083@kernel.org>
References: <20261210010815.1596371-1-koralilgun@gmail.com> <20261210010815.1596371-2-koralilgun@gmail.com> <179695299353.3148.10132850497569049083@kernel.org>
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

On Fri, Dec 11, 2026 at 01:36:33AM +0000, netdev-bot+sashiko@kernel.org wrote:
> On this error path the port gives back the internal VLAN of the
> bridge and then asks ofdpa_port_internal_vlan_id_get() for one for
> dev->ifindex.

[...]

> Would it work to save the old internal_vlan_id and keep the reference
> on the dev->ifindex entry until the join has succeeded? The rollback
> could then restore the saved ID without any allocation.

The undo does the same put and get as ofdpa_port_bridge_leave(). So
after each leave that succeeds, the port can also come back with
another internal VLAN ID, or with ID 0 when the allocation fails, and
the join itself takes ID 0 on that failure too. Whatever a new ID does
to the routes, it does after each leave already. A fix belongs in the
ID handling of the join and the leave together, so v5 keeps the undo as
it is and states the limit in the changelog.

> That handler does more than set the ageing time of the port, which is
> all the changelog says it does:

Right, the sentence was wrong. A join and a leave that succeed leave the
same ofdpa->ageing_time, because the leave restores neither ageing
time, so v5 keeps the handler and fixes the changelog.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.
