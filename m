Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798877099;
	b=WLdxMGQjDQiCSiy73jk/1moxzCPvg7lmOKLket3bFyR/5ospEao+y+lf4X4m13WbeZkp
	 /UGXfBvivX6OKcsxQJqL+1QPwFRg1G2U3hhCKKbnbi+nV+v0Gspi0UVW9xO3jclAD4bv1
	 FC+q2wHvBpCpAYAZMJdAy/ieVYgjWn1kEgrLYOuZq+qgNtijnHu5vZAzSy/4B8JLaT4S0
	 a943+2FSPuvgdmUe2smoX1gaUcweqMzsYHRhs0rnBB1M+CIJkqi0ks/X5lzZsxh3BOsYW
	 gNLE/3rsBYx1wnjDGcVXxbt34b1yFTg5QvbKzG5KcSYaTXMxt8ov54ByKqvN429AxnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798877099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/Bnw4N8uD0ROmhPREGKWGzW71D/odRtZ2I/P277686I=;
	b=G9qNViBKF7TKy3uRV8jM3rQPwowwiMbTDZbyDCTWiaukbRpKMW03kJDbvuq8CxoOrxxu
	 XdtsqLM0ITHqdoGnSNgew1Oiy/M9Yg4TZBxApTVtRnR18UTteEbHKKu9bra9qfsIZzqa0
	 x8Wi8Yb75C/vn5KGNT9PmxnUjoL6WfCTtry/8DpJDHPIzsGi8zIPsI0D6TiQljkCOp6Ol
	 EE0LCXQxRuy0HBTRnJ5NqyTbleEBazjn+RE2jpsuvmRa1eRT70aTaatCDt4ucHAVC977B
	 KxsgqTq6q6kQWgijq8wsn0KB3CpxJov4WKPV8crRUpJYI/xKxemLY4CGmSvmMiQ2P2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQBGYbOG;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE58F606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 08:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE58F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQBGYbOG
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso4866543b3a.1
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 00:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798877098; x=1799481898; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/Bnw4N8uD0ROmhPREGKWGzW71D/odRtZ2I/P277686I=;
        b=PQBGYbOGCjCJ3BnoooUjHXCUEMoxXdIDys+ukhFQfiKSNU1BCTU1ZJeSu5t80QWkRE
         Pw87gHpgB+8M7JO44J3L5X7O0CRWPQRCemUECvphJVnkHP0CtuNf/TOPkzDWUMULzVcZ
         LkS3FKyB1ZshxXUu6Zquwlq76d+g9wiXd3P52JOXwg7k6mfnKcVcYPu7oZsmvBTWdnjz
         5vBHTugP9XlSFvJfMN/xyKo/AwPMnZarVhjemw6uYnZxP47B3e1yDiqyUStryJE3RcU6
         mBIkDsxvPzz4ec+f2AzTNloja91C1xw10w71JRKGb9BLwM8FCFoAKnmVXJ+IZQCS8mmS
         gg3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798877098; x=1799481898;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Bnw4N8uD0ROmhPREGKWGzW71D/odRtZ2I/P277686I=;
        b=G6S5u6Y4Fbn0u6CIjQxUBO0aXmS/LRY9iC2Eb+mdbX3IHDROGtT4MIKeZ6sPfhwOOA
         DIjVgN6xa5Eqmxj3nk+wHsZzkfx0QmSCCvgtlGnQSlWycwkao3Tk4okMVx8eN7jDQ42x
         KlLJdTn5s3egigoMTYvEfnKOfzYcytjy/QEvREVfwya1H2nWsBAMQDrczr5516GsMnoI
         YsE6cdZMxT4NYADgS0t3FY0SjLGy/uDNDqcaK159t8nxjIwIvd31K1jFsTw43J00a2sl
         ToZ2TnNYlJ+QWqhdqLXaZZIQtLutX3qy1/g8zkcokcUEkU7vKQXcN00v7+hf47bmaT5P
         T5cQ==
X-Forwarded-Encrypted: i=1; AL+hErGRbbC22sOFEbSkan1L+l1RQ4esusJtUsexdK2YmjNv+JwlsSQfiBcOKiVDF3D/fwhQvfkKxOE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNrTlKjM+KO1EQMyjydmrfus0J7+rKncc96Z3HcvryyICHjjJq
	/+W5MJvGvg5JkWGkx/i+Q11Vgj5BRJqJZYrw9J+7OBRxQger8aEbznp9
X-Gm-Gg: AZFdTZdk6c9XlJ4v7ayoL51XmwrhjnY9NttSoCq9j2mkebXXQ2b4VHjelXLTl5Px1CC
	/KZFiAZY8vu9SihOxcBuy+PW9+q9nKSwgw5hAOV5qQYHDfX6daKH02AxRx63Zd2eA+wm4sFMugd
	5Da7oTpmCrIJlCm8uWkxk5V4Yf+wCsc2dYlS1q2cZvZ6bTxOfMXFO67ZLQsEXD7q4XO8jgsiWom
	iO54V4X/nrmchsDJ8r3yOWS2806ronHC9JcemteJRqCVY7l6uniPjKxk91Xr28yKzL9cacYGm1N
	ouH4Z3DiX1JQZoGVzn4sFDt0aPDQXtFua4Ai8lWCsQZWAv/QSjpxx2xMSVHB3Qx//iy9lysr+sM
	v9jaOHp46zAIKUwNVoY42oBnLq96qqcn830k/V3CeCcKLhY8VfdsfUwp9gHOuxCOFl5fm3fozh5
	2OUgCXO+FR2mRUNLXafa+VOpy+eZHWep9yvh2Ru/s9+ywCfQaSEZjCQIQ7+ueSA+658Kb5vObdH
	D425QrmB+pfEXCeVrg5zD0lfSyxmn+DmnChjecDbQLofEmiIikvx1xyhJ0yUbgDuBk0K0uZlOjP
	5EpkdVMEze7mLwdrp4ZMwhSN+4wbSmtV66kDJuMS+2scX1EYlRpY3WFTFyYv6IBLWQ==
X-Received: by 2002:a17:90b:28c6:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3bbbb6be043mr16601183a91.29.1798877097863;
        Sat, 02 Jan 2027 00:04:57 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bd31278cb5sm3509103a91.4.2027.01.02.00.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:04:57 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: ozgun@wakefield.co,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] l2tp: fix use-after-free of the route and device in the reorder queue
Date: Sat,  2 Jan 2027 17:04:51 +0900
Message-ID: <20270102080452.362-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20270101104025.1964-1-sbfmt06@gmail.com>
References: <20270101104025.1964-1-sbfmt06@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Jan 01, 2027 at 07:40:25PM +0900, Minjun Choi wrote:
> If the session socket is not bound to a PPP channel, pppol2tp_recv() then
> calls sock_queue_rcv_skb(), and skb_dst_force() writes to the refcount of
> the freed route:

Özgün Kültekin reported this on December 12, with a KASAN report and a
patch, in the thread of another L2TP patch. Sorry, I had missed that.
Please add:

Reported-by: Özgün Kültekin <ozgun@wakefield.co>
Closes: https://lore.kernel.org/netdev/CAAHB2_F_W13KKqPPbCV7NmssSJiOZeLcjTPZog5MoeR7dJZyrg@mail.gmail.com/

Paolo asked for a formal patch there, and I have not found one on the
list. Both patches drop the route in l2tp_recv_common(). This one also
replaces skb->dev, which can go away in the same way.

Özgün, if you would rather send your own patch, please tell me.

Thanks,
Minjun
