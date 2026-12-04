Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347036;
	b=Bf8Z8EZUMTQqRL4DOeCV7HqvyJztoUrLyInYtLKFjS7aipjSIcDuz7ozyfdITXas7Ugc
	 MiZ5fpcb1MVMe2wliuxAYx1WeRRuOOBDUMnxETnQvw+ZsyuHnaR5LtQkpku6/3wsgiKfB
	 NjvRUS99/TVNzfNZBvU2aRLHhbqbemhpc8ohm/i5Shz1vPsn50Wx20P4VbYF1Id1/zBxn
	 fl+dOjpfX74PlHolXLGANiKtuGAvRK5l6M1iX0ZmHLSi7oD0n69wqEicMC4lJoOHxjr5b
	 iJP1K6A8O0h7+gGYVHikYppOlkZ8GGuisyUc7xvffQo0V/3aLFodT4nO2BiP6knjfbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LBTd8jVocwiHr5iTu7F+SuY4d64bdTXtiSn2rU/5Wio=;
	b=yuGzEV51ujlGiDehTrueLS9dzYHbNIq+MFhChhRvVsAVGbu+nijDaw4OYKAw+FauIgiu
	 pTj4PskPqdvsT7AgAu/ABJ33sYPzvYOMJWGtIyBCSFC701bOuQFkTrw1ZRO3s+lTYSXuP
	 SsmFP8pXWruEaYPouY6s3PAkNW1Ui9FJ24/4kgjCIzRqPei0JBaXhn7/KNkoy0xaA/wc7
	 wjfCCurG+Pj8r9R1R3NyY/YFKsLRxnR+qseCjtpPGqgI21QXp9vCaNSRH3lxzf7rVmUzo
	 Ch/Qc6EWcM9HemXGYaoY9kzSSyPn7166HZeFBxRxFuoNfnKYjdi3icpr/yCWHmDx+4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Hs+p6uET;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBD6606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 01:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBD6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Hs+p6uET
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9495d543b91so22112085a.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 17:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796347035; x=1796951835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBTd8jVocwiHr5iTu7F+SuY4d64bdTXtiSn2rU/5Wio=;
        b=Hs+p6uET7eJfu5FB9QG33ReWukFRhs4hLhd+oS3D+BVavei814/v84dpwlxklmWl50
         Ug6O447s1kRjivfng2Uuh32Q8yjHG3yv8RIsHRA7kVDE84zG5E/jjFl9TjkQDdfIfC+M
         HwTzg0yB2P71+HnLfd9vF+vA9Jvw1EGdc6aCq3bN1DtT4MNiW6g+qQjZcoyeKzPrC+WT
         +K2xoIOM2DLaQ2xQPLDG6Hp3U5hdxbNGxzvvQxluzajuusrfLgH5hU24hU1s624cfkX/
         +XJfHe30J2OdKdVG916fMABKBmKFBSA0xTqL1fGWwfpqccUx4w1NNL8q/ymBKlhxGKuA
         +kyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347035; x=1796951835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LBTd8jVocwiHr5iTu7F+SuY4d64bdTXtiSn2rU/5Wio=;
        b=gomzfDmGL6mo5u+88f4xVeOMIvhHzZ7kc7jx4nNSQwhsrKEbsMd5I54a7rpsSUJQsQ
         hG9MNvjRXZilPCbKXvN0XzHVAei+CNuqJ0tEeDcxUhxygcAiIyWJRi76wqEjpa79xIsg
         v32H7dsteDPwMs+G68hs1fwmRPcz5HdW5SlAwXwxa7NsON2KY+n2OH88Ce00OqIVEuDK
         hTx/+rgMV6fdWay1yqI8SpnmyqibQTNmRzFUTzt9SsR8eo/+ihizyE2BapM3S1rrCoWU
         7W31/O0N7BBwb8s2cYVCrDXi7HbkUogh5tNr2f44itDKHM3CwnFx+G32En4/9LDNT5gE
         ifhA==
X-Gm-Message-State: APuU4Z/JQOrZIbDvL8OFEZ92GZqG9pN7fIUnHytZR0prDuEnmksUzCwN
	rOGsPi432nVIl3JSr33PZ7igXBgzwA4jrDPdnL4JDZft0NlLvskx3sMpPAFaNtOO7Y0=
X-Gm-Gg: AZFdTZeIyuT8+pOeryvXuX1QP2TNcBcDaEJ/80ddUZb4k6m3qzmQgDIWubFCxpwStRC
	ca95lBkXNwwJY1lfB2rOs+vkUODLXigN0FG8pzQQeJn/EoGLded7/zo9KpvtQLn3yom4/MBGlyD
	i4vPlmHnnn6uYnWvFS2IsjcFltMYC9TKTU9UVKEoBEGnJdcHLS9oSUb19EbMzhJEYOS54I4ob0w
	RRe81NzS7b99e5M27112oZii+ZI5uk2xh2HE4kgtqNnNAKQEaf4vIY+fwx4NHqEdWIBoeB7WZXt
	SLl3aT2wncDnLAne6qYkAJL/v+kIw0aNvJJO6BkaXHOv+RwY0+DhNLOgwvxGWXHbAxcsxGFIWr8
	r0MUVG0xncu2Lir8NmGgSS6rPsaU4PQx7idNCdH0Wjjw+PPb+LJYTwgMLFfyVxS0aPWynaXGyRt
	KmM0oDUQl+lf0kFYgq5OqMuIhObQmUJVlC7GGR8uBZ6l6yndxUQCd0dQVsWvGrC/UEYhDAYfw9k
	spxMWYnh4VSYO7gUxzjDAW32gsVH9lY0uNis26vK4wqNiXfIiAz+lt/hdrcald8HS7PIvTld7sP
	4UwpDKT1NThi58u5x/FKJwCHdw7t5gfsTUsk32mqJ3HiURflYtqLyNRn0AvBQnKXoYvkH7Lauz5
	5
X-Received: by 2002:a05:620a:4405:b0:93b:d7a2:dd2b with SMTP id af79cd13be357-94a82ddb0e1mr83996685a.59.1796347034841;
        Thu, 03 Dec 2026 17:17:14 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm99721085a.12.2026.12.03.17.17.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:17:14 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Tung Nguyen <tung.quang.nguyen@est.tech>
Cc: netdev@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jon Maloy <jmaloy@redhat.com>,
	Simon Horman <horms@kernel.org>,
	tipc-discussion@lists.sourceforge.net,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH net v2 2/2] tipc: reject SYN sent from a connection-oriented socket to a datagram server
Date: Thu,  3 Dec 2026 20:17:13 -0500
Message-ID: <20261204011713.38929-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204003240.63452-3-tung.quang.nguyen@est.tech>
References: <20261204003240.63452-1-tung.quang.nguyen@est.tech> <20261204003240.63452-3-tung.quang.nguyen@est.tech>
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

Hi Tung,

Thanks for picking these up. In 2/2, the new condition is narrower
than the existing (!sk_conn && msg_connected(hdr)) line right after it,
which the patch leaves in place, so as far as I can tell it doesn't
change behaviour. __tipc_sendmsg() sends a SYN as a NAMED or DIRECT
message with the SYN bit set, so msg_connected() (TIPC_CONN_MSG) won't
match it. Did you mean msg_is_syn(hdr) instead of msg_connected(hdr)?

Andrew

---
I checked this with Claude Opus 5.5 by reading net/tipc/socket.c and
net/tipc/msg.h on mainline; I haven't run the patch.
