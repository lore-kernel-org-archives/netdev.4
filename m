Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694606;
	b=MN334k+8x5gDQp1yBl9AELBC93rNWU/FDeQuUfwe7e6Pe5QS9dCo+WCC1xQ1qi1FCPJw
	 IVdsLaDmeguA5X+6DyVO/EXZhNtZmzUGnWKtA8COP26SVUMjZsjpicnTOVLsWZlkv+ZIR
	 Qv8feUHYatCyJv06NvP7osYiKQI1eqOcmmF+m9NH3Su+fB/35jfLycWLZhzQwJWDeFYfU
	 AWL/UK9wqnaYbSZXp0uuDsYhE+2LbxsJL/ltN1T3fDILnntgh/wPME7576/WVB4rL82ah
	 CIHXu5zUETp1gqbEN+WlIqy5aNiloodWyBSnfJPLBnDH9hY5FcSBu72Qwv6GwkIMU3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v8TgbYcBKcAZetuNQUHOiWRhY0FzGqLKRD3pA4YMEdw=;
	b=0SB6XeBmDd1BtcwxrAAaBw0KkT3bsktItoY/wVD80rqhMgZxlXZjZvVIxHzhRxGW6NXr
	 qPWD9aFqtTxcfE43nuctNGoLjNhTqnnY+1uUU/x/fFu0npPeTjHhVBX+Ol756p9WzMxtD
	 Dax0t3pJOZYZxZnIYsQo9KzTJpQcmA6QhcN6ykR6EQVRaFpXSA95lNjzDDZ3fzAsju39W
	 rAhuHLDxZXHyi8R90oAMSWzfiid7EGfiGKyDvyr5jMmM/yLtEqQGdd/VddjCdiKb05ujm
	 fybJXW1vfXXi6rTemLrdPLTJbu78jDInb0ftBYvd6xIHqMxuA1w+uRB4/5BptgbgNaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=Z8Pd2Rkx;
	arc=none smtp.remote-ip=209.85.222.228
Received: from mail-qk1-f228.google.com (mail-qk1-f228.google.com [209.85.222.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DD8606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DD8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=Z8Pd2Rkx
Received: by mail-qk1-f228.google.com with SMTP id af79cd13be357-949680e6d82so425190785a.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796694604; x=1797299404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8TgbYcBKcAZetuNQUHOiWRhY0FzGqLKRD3pA4YMEdw=;
        b=Z8Pd2RkxxI+brlrNA5OjPVesLJWU8s0KJAOW7ECuG/H4OqGv01cRPU7CHFXNzJ+s4K
         UksQQYrDWK7cGTQzfhyVS2gN9ieY40ad2lVNleH9Behcweet6oqzn6NfCT//ufcZTEbH
         6f/tUxAT0Lxi8od4PhWusoaZFcT7d1RWQ1no/nbJD0LgOcMe18UxaQk24o1QLBks0J0N
         34IEmgF+SzDWQPBaJQ6ILIi2DbkiI4alavr7WzMmPoSL0xevk9FwYz2cXndXzCv4xLOz
         6BBh7rgiKzyFFF47WfZo2pwos7iELacmOa57jXoKZ3wt/rDUc91TJB85AL48bKS4Afte
         Bjog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694604; x=1797299404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v8TgbYcBKcAZetuNQUHOiWRhY0FzGqLKRD3pA4YMEdw=;
        b=iRlYO0kJ9LBXcshLKvSzsxtUiGFWw6HyYMId04AXw6gqq+PpIu6LQWQ1aUABm1f4Ky
         1T6DO7WlhRPi8CM7ICeyWu3hjihcsaGnT9TDKTyc2sKY0YnGlANTZL8XXYwFHfSXNl2F
         uDhWO+g01FMWgH66WXwpNfCtmTJkq+nXptavgm5yiQKe7cSUrYsAdSasxhzLGowtQvCn
         aXmGJtVcpQ+gwrSvMTJHFYnJZTvMQwz7kpwzspM6aKnJbHsGTCpKeH7YeWZY19ZA2Gtd
         UUjQUDIQWythNpabIJF6Np9Pp/qs9WBZS+kXGGDcKKMKxQOR1l+kC4ZMnMoNRgSLtP5Q
         9jGw==
X-Forwarded-Encrypted: i=1; AL+hErGiq5OsoyVf9nDsJXtPNyQ4MU6OMTMCkyR1IKH5xIDsGuiEXANVEoMTjqrFPhGD1NQ5AAubtXc=@vger.kernel.org
X-Gm-Message-State: APuU4Z98yXLYx5Ij/9F1K4CAZsJZSVmWiAp9JCX/O42Jm3xZTHP/gWzl
	CMy6Fqw7c674LRcCSKPKWnUtrsN7F6BA4/nZ2ap62Sc2bJTIAUAUt4rIHfuYPEz1BWN5AZuNYil
	y47gttmDRpbwNCEeNuly+MXlgBnu9dfkcWZfwqce9Ljw7oNIaDZqA
X-Gm-Gg: AZFdTZcoRYQxBN7hO4uc+1WIfcx34a2u19nGsWXZxfI8WjO7r1xVU7cD0N8fjqJHRpP
	t9U8tXvNMAMEp8gb5jePclE5O+V9pMbj4T1hM8iMKYnoDvmujI2QbYOUIaUJLd8zXPTDU27XqfX
	vpt1dP4cLKBrjV5CWznXI4kG8KfiyVWs14PVdhUOE57W3Shlvb1W284yoYDjSKSqtNhGcUTaomT
	Vj4PJFmiJx6YTfmA2KN1ZwlDNEjHtw93EjxoKTopcED+If2bSo+eUsCis0noG5fMEZmXA5Vohhp
	bKk1QerLoiV4HjCjFYG7fRPl18WsdPBKhqQBeDLA3e2djGUulB8GNIjxzrwInY4jjVOnhX/n431
	zuyj0JvMHxmcUONOpcM8Z+Q==
X-Received: by 2002:a05:620a:84c7:b0:949:9388:41db with SMTP id af79cd13be357-94a82f12d7dmr1777383085a.58.1796694604511;
        Mon, 07 Dec 2026 17:50:04 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94a7e786b51sm92175885a.12.2026.12.07.17.50.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 17:50:04 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] udp: drop skb extensions before deferring the free of a consumed skb
Date: Mon,  7 Dec 2026 17:50:02 -0800
Message-ID: <fc7e7dee-0791-40ba-98a8-c37672d1e2a9@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179608303318.3146.3152537105022972219@kernel.org>
References: <c3d49b69-bd8d-4c34-b02d-60b64d175610@mid.andrii.net> <179608303318.3146.3152537105022972219@kernel.org>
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

Sashiko (netdev AI review) wrote:
> Does this cover reassembled datagrams? skb_ext_reset() drops extensions
> only on the head skb. Fragments that were not coalesced stay on
> skb_shinfo(head)->frag_list, and each keeps its own skb_ext and sec_path.
[...]
> Do the frag_list skbs need their extensions released here too, or
> should skbs like these not be deferred at all?

It does not cover them, going by the code; not reproduced. That case is
no worse with this patch, so I would like it applied as it is. The
fragments get a separate patch; where the fix goes is still open.

> This isn't a bug introduced by this patch, but does TCP have the same
> problem? The commit message says secpath_reset() alone is not enough,
> and TCP uses only that:
[...]
> Should tcp_eat_recv_skb() or tcp_cleanup_skb() also call skb_ext_reset()?

Yes, in tcp_cleanup_skb(): that is the TCP patch posted with this one.
The TCP patch's review is answered on its thread, and it gets a v2:
https://lore.kernel.org/netdev/bd169df0-f88c-417b-91aa-c9b0f11a28b8@mid.andrii.net/

Andrii Tereshchenko
