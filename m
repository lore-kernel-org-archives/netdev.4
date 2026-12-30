Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616259;
	b=luhzW9K6ECAxXKXf5x5iyoewysuwYgOcgOrKHMIilQXscKBiYt/DlNfyKKZq4bOW1njd
	 hmYpsA8jUzcfbUtzlBBbaytQIDGR05zdMU/fMKjyJt7vMbFSOgYzmDO7aSbyvixSOcJGG
	 BEJT/osaAGXr06npPw3W7L5AU1EOXxcZVXxxGE+Ve3RkIPp6IjLmA6Y4KB9w12dVz7gd5
	 059VPRQJv3qXsFwtE0m5apYo+nNoHi0kan8hGA0lWAtATh25Eehrmwh5JHJRZ/91EamJ/
	 uljwiJPk8/Z454jziOZgg4hT85Zl9bS6iWuOKCCdLZYmicIACqxJPt72jolUmAnpEww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=biV6mVmLG0WXr7bbRq164KAAlU0lnnyZTm/ZaN5ovCk=;
	b=vldQjws7N6VisH8m+A4uMjhBEP3Htj8OYRbAro3z9XKcjgEnCZfElUzRj6iQ6hL3jN9a
	 dzGCaeyC/fnhfwdHpjAmNKaJLbFeI5PpVNkax2kiGOrNfV1W37XlXuffZ63+3cJ43OmJL
	 TCcUEG/Y7IaeOjGyLk1Ezqj50yWvTdz6UyDeYBLOcjUQqFwxOPQB4F7gWzFLQFgIiE+Mw
	 LkowrOFxGClB9mJDmbZtBcOkPw8/qNGUPBgFnLTy/rYYZksmvN6D5Tvg1IKfHqYxrRy1U
	 5qJI7f0IHC4LUJptHuARpsKz+s+vc/nAwxaaXHJGbEdjy1pETR4E3xwP2NOzZC8ttfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tJXpmxN/";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A9B606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A9B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJXpmxN/
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so3209676a91.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798616259; x=1799221059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=biV6mVmLG0WXr7bbRq164KAAlU0lnnyZTm/ZaN5ovCk=;
        b=tJXpmxN/k08MzjaWPzEkJbVs+TzgoC7Ievx8Cc87K6LxTVc/FPKOiSpP5Rqv5urDQM
         XI7ED8t5po1Fv9DXv6hwt0/pPHolZ/X0jt6i3FAHBDvQoqqIzPIndaoqtbaGumOfHuKJ
         rODG/l5KqsthqxhMQbKd6ZhqSGK5bexE24BzOA9Zyl4PdrYKVWha4v/Bthqdv5m8FTDO
         p63uiuU/AYW7ut4gwrjzIv+2PdD7DPCINdP5KgB4kJb49X/gXEwGIj8Lg6n2Bk7BwLaM
         Wn1B1SE5JvF2Md+Dy7PR6IeV8rGA3saIw2zQNmjsQ4NssOMWxKBurDYG28Wac9GeJ1mp
         +IFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798616259; x=1799221059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=biV6mVmLG0WXr7bbRq164KAAlU0lnnyZTm/ZaN5ovCk=;
        b=FiGT6evSIAGsIFRDBA++9k9h1WZOpFVB3SNv0rMQxMvQNRwxhZURY2B05WCNJUkpp4
         s76Q8NSilFpvFTC34K8UMx76m8iEkQfGgxbvkovnINDUvLzWCk2/gBCW/TKv+zqk805l
         tcdzpKobjvAYI2R8tPY2NBu8RqKA0VdX+enVk2oCbBtMQkC4Eqb/b2y1/b/I/eay2gzx
         jlDqGo5Mq7st6ABMT9PS3PT/f8Y7J6WcskmjE6GqgAIixaVDmgOUMDZp7VoyuDSBs9v8
         yxdqg+aALLN9JAxVq401sHjzw5uHZVr8JLorUz+fsgKCQ2psugYXwsZMdiQRwLyA0tsF
         z8xQ==
X-Gm-Message-State: AB4q+uE42020obm4ULEJZZWPQeiPoa6rRmEhqG9jpDTCztnf9EfrzGew
	Py3G8S0pEl25EjaYMcJb2eUGeYwKLrlWgwqdAF89icAFAnBGjSZzzjbss+WYC3sc
X-Gm-Gg: AZFdTZcTN5n8c2YeR/b6wRQnP6fYq834RqWtw58D1n+xC3gCQb/JZEWdrfxXbJV7/aY
	i98CVi+Av8mpuxVZJbIy4qM86MRItR8frCfnstvv4wr2WTKmDJTn1nsTDx2TjaZ+fYiR20FvS4t
	60u/ieRIb8yNpNwd/lkzETklbkiVLhMz3hssGjxHqQp/1wL1fZLsTl9lDeKTe3mxNCkpKomWAyZ
	jfejPvQzuyq+x/MwBEe6pq4+G5keeGzRI0EGe0GceLXQAgzrVsq8wiVJFBAaZiSuKI2BQxAwFu/
	DZ+ggmzzrH5H7dGOrbJNUXV0q+QVLXwGkO0c4dC9OmAs0c9ZL2kGDHF2jaoIXYis5el2noB1fjJ
	uvDUF/wAbqQtCdUn8/A0LJ9/lKg5wswelcgYTskypmMmr5BrgB6ymhjJgleA6bRH6F1u00QSgR9
	GzVD37vUxDj5lLCK1PrmSmhbKSLPMwIU9L4Ug0fepu0WeDMoLsxX2OWueczrbBlzsvYsyWL89vW
	HZGIYn9PpWbY1o6SaQna2e+lekMzTIHrjsPmj6jglzneh6B/h7HYrqOUvvPplIG22lw8PSLY7Ws
	m42VdS6qmOJGGdhHPjqDQl5OKCDHVxtcjMkHTUjv+WTAee1XLX/P5KRdKC4vXh7RTwkKlTK7aRk
	DLmrqOFEmM1Hm5tpcASPYN90=
X-Received: by 2002:a17:90b:588d:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3bbbb5c11f7mr18794545a91.27.1798616258671;
        Tue, 29 Dec 2026 23:37:38 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:3705::57b:1d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm35672501a91.6.2026.12.29.23.37.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:37:38 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: netdev@vger.kernel.org
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: Re: [PATCH net v3 2/2] selftests: net: add CBS link change notifier test
Date: Wed, 30 Dec 2026 15:37:31 +0800
Message-ID: <20261230073731.29353-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <3c7c6d4b97652599d4a1012b14f006e31ae26724.1798346362.git.zhiqizhangg@gmail.com>
References: <cover.1798346362.git.zhiqizhangg@gmail.com> <3c7c6d4b97652599d4a1012b14f006e31ae26724.1798346362.git.zhiqizhangg@gmail.com>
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

pw-bot: cr

Superseded by v4:
https://lore.kernel.org/netdev/cover.1798609869.git.zhiqizhangg@gmail.com/
