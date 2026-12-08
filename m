Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702680;
	b=sMPKvJzm8TOlwazDzE5GRp0Cu5K3wIMOeEeL7M7kGkyRuYX6khRV5BAljUbaf+kFMfE0
	 HwnQNrjyrNeVjqG3JiZ9t4Lqwux68sO1yMAxhl1oB1CVBNvnwGtm7VGS0wxAmckVKWrbz
	 yxvZiKKIxGBNmsIn3LuPXU6wQIwzCwaE9iN0acskT5k4p55c0RfAaocOIcXZp2WX6tRLD
	 b82497KWRY++42PG1RYwxfsJPDU0aR7g+QJURGzXJpXfnti6E80+APdf5ZqLxFGYgd6w0
	 HZ/jo/zKmm5JUj6YT4yBeks51LuXGCAKp1sWfFS2J5hH6j3NB7nAX6X20YKGXwwJX3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GTmiVhL6gx0WE/glL005vC7Y+8nW8cNU7M2G3VamQB4=;
	b=p/itO6yCvFTwJYh3scB81r4zMWn3yRHHNi0uBdgBBreURKpZbYDHOSh2zylisKpklgyE
	 06QILSXpyhYEg3EgGoAL7kKyn1QFGkFuYN8+qmjD18WPfc3jHOY8HsfuRYl5CEFhOQmtD
	 I3fXKvcrfSbdKa3F0B3fTCKA674FTqi1jUzWj2ePsfen/DF3J8tJIUlNwaboNelpJMNCE
	 xDNyRSHMnZ8Z9hTS8balTdNMvuNA0T1lp5T8dGRMa90f6bzKAScaxV5tdKxfKCtYo0AHW
	 ycj9nCq/lYK1s2PIQuCMN2U76rxcwjbbJpELFUpWWf2Wzj0vF1yazWbDhLr+sBGqF0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=WgMQhoGL;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B571B606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B571B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=WgMQhoGL
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so734433b3a.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796702679; x=1797307479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GTmiVhL6gx0WE/glL005vC7Y+8nW8cNU7M2G3VamQB4=;
        b=WgMQhoGL3u2hsmQQyPpoky9xbkaMZnNfsghHb0HnHtVnqnGO6ptj7QzrkErLft4d7Z
         qNP6HUn7fw7BxHQfVoVNYHCx+pH/WEtKMnacPu69FiMx/+yMZnGWxc40yOKtXol94ZTT
         4SVYAStltfcMYwv1x3Znsb0SkcOWl0FcoHWDPeosYty6fQ2qDFZuKUHOodAGclv+JtnJ
         mmvr2dQ1+rej5Z0dwG2cHmTg+g208JLK24jFj/a60fQJeqaYqTRQxBut4b4qRKuhQW8v
         iIXBAPPjjQ+xZSPronvHZUWiR70KK8knaXdx5rsML6nW+Z051afgNB+EKJTw4Qpmo06Q
         7log==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702679; x=1797307479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GTmiVhL6gx0WE/glL005vC7Y+8nW8cNU7M2G3VamQB4=;
        b=MrXzGFWilYyENkHvAcjCC5uRs0VrT6rkj2+Lzz8BWhra+mCR7OcHT3PBpKVl7U6BsH
         TkfvFUmLRRwJ340wURUGP8X3KujpOejDNRDwBRj9D6Hn5FrF0mW7vBn6fFuTI1ezap5A
         gU29JyB9CB0G7H4VvznnV07su6cvWaYbq9QEC9IBajxM/0jwsiyjBcAJ0QPUPlsilj20
         t8K/iR5OxTqgWe5KJwYdKhEoc4qxA4dl8jmh3zyiHsNoCnux8+av5LQRAXj6P4UYf25h
         IIU4x2jkJ6yl78WtkvMyoQrL7JyEIdJM1XS22WU1YpE34EhivHBcenkvubseiMQYfh81
         HbRg==
X-Forwarded-Encrypted: i=1; AL+hErGgiAkGkP4SBOD/QrAt9BorEuJpp1IoBs28I6cIRczTgHCovLddBYTyl7uVHkYebZpGLqGEQyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHlK+TtU15Iq6EWCzSUQl1uTOrSFgow0YIhUrtZpAwrzITq7IJ
	jWTLfSqEffE+p78x4225m9c54/yz9sjBm7gz5g7FDbvy4uQtT92my9JvrMO1BF8DPoYW+0rpJ8+
	gtMKxAWyVBqiQeDcYtEPtZPqyXKTeBQQT64ioBSbJ1tQmKaDTCEJm
X-Gm-Gg: AZFdTZcC382+isG7ZeMaGAhz3N97rZNRgv2bElV57AGmKTffGMLPf21BhRZh4ok0X/2
	GXHXcjIWyxmYywXDXeCz8+xXju34EsfpgFYbd+wPyJqUdSMITkJJObUGN3J2PHFKdTasgKD7lrb
	xeiMknHKRlutuEYEyxWrL8wuUkB54El0DttY99FsFVAgxb1dLmHRdH9qO12OskjE15cKXPZQ0UZ
	+c89OZxipG5oxyYf7J4aasa1y30FGGH2NboUSIsA9B7xYT2K+Y/uv8MRSUUlkbTlaC3E5S2d3bq
	79T2G5Gy4xzsDyyHgzOvvcVXEHF6RuIXTMMpSLVnOwpCghFAHyFlWDc+GFBi6h/tm2GdL9+/T/L
	d/hQ2NO0BaIZHQaOUnRkw3r91Gv0=
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b5e0600e4dmr10251566a91.14.1796702679122;
        Mon, 07 Dec 2026 20:04:39 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd56ca9sm1017089a91.6.2026.12.07.20.04.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 20:04:39 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] tcp: drop skb extensions before queueing a received skb
Date: Mon,  7 Dec 2026 20:04:37 -0800
Message-ID: <c429e697-0c44-4dc6-84d3-39f20fbdec6e@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20744b6a-6df2-4a80-b9ef-8c9f0cccc50b@mid.andrii.net>
References: <bd169df0-f88c-417b-91aa-c9b0f11a28b8@mid.andrii.net> <179608651264.3146.13590410168903598099@kernel.org> <20744b6a-6df2-4a80-b9ef-8c9f0cccc50b@mid.andrii.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

The v2 moves to Friday, 11 December. Willem de Bruijn asked on the UDP
thread for the UDP and TCP fixes to go as one series, with the
fragments on a reassembled skb's frag_list fixed too; this patch misses
them as well:
https://lore.kernel.org/netdev/willemb.2492d2d4eba8@google.com/

Andrii Tereshchenko
