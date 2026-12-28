Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435789;
	b=AzCBrFnxmx8TNZQ68wlBNQzQ5Amt8DcL1qP5NKUJHqvdeXjbiXf+rg4aySoyV2TT4QH0
	 5v0JZYVCm/PycrWLWT0bWCtrQANy+ySbVUnhXNZC3cXHzGGoPhPlootFmg0EsbP+5A/Ay
	 9ufIuyiIxPOGP1aqyJzepTfHCHSjnuC8oMph9XL4a45vYxyfVNCOOWzdBRTXamUOz9uU7
	 MHgVESBuAkZydZDMnrnCP2TFrpSWaZfEfeEdeZRZE35j049yP9vyarVBE9ysvrDlcFVkN
	 +TXQdgj30ktkMy7SM+mm2nkoGL6eseNBi02zqLrUXf7KMMlzCq38SChj7VE4cb9tmwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LufxbEDh2HxBOKfukrF7k7QKNHTLcmr2UCeJVUQe3LY=;
	b=D54dg+u03B8NaHQyqGds4FeQ8tA7EMkKL64vqFLw3rcp1sC7bTFVt6LPZHRmNDIjwK+f
	 IOCdq3aZx1bGXjLgKctEMxCTwCE/95kEKz3Rb2G0Ln9JpIhXPOw50g1M3g6UmYGtROrcQ
	 74ngCxC8rMnI52LQNczSQV+mVFVnYktGbxGajXZfhFfBXXGAJyqPPQygltTDuytxqzfVI
	 rCSo4JDZ9zfHyQxgGqpnfwxQr/xZcGDoI+y9T/GHWnmdDpt9YnfnyC76SWOyN29rx17ro
	 6D1Ijuvn3LYJYjs9oIOLgEa3juleMtYxLC99N8vcaN4kKa1cBRF+6eWW0Rk7fO/JQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmYhASwh;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827C7606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 05:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827C7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmYhASwh
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7dd7a49a38eso3263854137.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 21:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798435788; x=1799040588; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LufxbEDh2HxBOKfukrF7k7QKNHTLcmr2UCeJVUQe3LY=;
        b=WmYhASwhZf30lqW83XZqB2P+XJqkESgfCG/611ZzwBhSxbX1eYxcYha+MMwA2fbOdK
         eFPFNs8gH7NQiG7JA+HzbObGc31hmpET++qVrhGKg86ZDhzIf63aAcsjgaLiOgW6cSdi
         h4L6xA5RwedW1wU9zj6AmKwA8FRd48722JwzVOmxXQ+IgFjs3kXJ/8n2LrJAFJoGPxOc
         s7zELCnxXn2nqz7BOTpCCy3H6dc43+VL9pUz5dzcZJ4v8h6AuPgnNHUVSZs43v5QEpZq
         KvV0jm8OYTqIF4GPigaru+ePVV7boKIQnswhw2uZmVxuOknwFT2DMiBcPPTsZlNpjy06
         kooA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435788; x=1799040588;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LufxbEDh2HxBOKfukrF7k7QKNHTLcmr2UCeJVUQe3LY=;
        b=iy9x/J0B8kRDuBQwEdBSCYjjvYLV6NV3Bk/QEd0Lz/JL9cbx1PL3uoeOW0raft0ZjK
         T71YZ9RzVCdTdPErzDasIZn9iKsaPn4yY2iJl9rmajTY9pEa1WajZh5L3ThB11oPUl2Y
         onJuIOITuVT93BqiNlI287X5991ANn1nuPjnlmBISfUCeX2+mu1IRiCyRRVPlJvMTfOT
         z4V+gRzYEt1ZSOO1cxn+mTwE7j+z4j8q/jPbCGoXGWOL/+CIGQq6/F4WnHKTjm4Wi7Nw
         8LZGgNzBCQpaoonMku1bYUvheR+fiVrNMgGOzgavZH7ze9C6uGCl8JMT1Iwi4EaC3C2x
         qr0w==
X-Gm-Message-State: AB4q+uEOaFIboBSwW8B7gKPFmqQzM5V9e+aD8cdQbpvj5KSAslVG2rKv
	bhFSRK+xKw9GkV3EC7SnkIjObPJZP3knRuIAsJdo4Yc8uT/B4c/lJ+br
X-Gm-Gg: AZFdTZdQLjcRXphBgVznv+7WISmIg9XyPLzdxGV4AD+wDdQKTUVpdCOFd/mm4jzJO3Y
	Ge23uvyhdvGmq0KsZR8snjurCgk4RWUN8/3QNlvCBFW9jwhSCKZjar3HHKSZq0/N6+PDB+mmYd6
	nIIKC4xiyC/XPOBW3MDiJTze+gyXUI2r8Z0+nN8aV08soCVupJ8srcb1LZrxP1mHQE+xLab5Let
	v8UefpKAV1+/lQ4rXTrkavRBLqiJBoOaDoitPLirFPiQh7qs2GYXedilIb+xZPfzjGMe26+TPn+
	2lq7Rc7HA6+kpyulJma8JvwtCwzM3mp2nacjAmUbiFj+Zg4wKDnB93KI7XnWYtt/uoqUnjW0f+E
	Jz04vCLAXGafF4G5Yta5U7vocbn2OXNfz9BL4gzEtBI8p+ktT7U9J/dMEi4zIzwj+ysD+AlalXk
	elGXm9zUANpRzerXUzJlWvb04o6ul2ZE8O89qJT5cUGXHKdPxAO+veyg6wjGNuSn6nP8T1jg7OY
	QKfYBv4Cxx793Qb2jzAB8YZcADPMgnE64yc9FOgOTFwMwDQGC31peeaX2OxBowGFVIGs3ctnQM5
	fE7Cy2X4OzCkS30qM843pvZp8lpYDKeDhn4wvAD8d/rZcRjBLN1GAm78ed9r3EnqeW9BNHF2U0A
	EUoNp3rnyXOQetrgq3Y2zBOR1iahJhydPyYScQx/EhmDZp5tOEO8hLWawhnI0P7qLuelBVbSbCQ
	==
X-Received: by 2002:a05:6102:2c02:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7ddbfcad5b7mr6143278137.0.1798435788203;
        Sun, 27 Dec 2026 21:29:48 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm8609908137.1.2026.12.27.21.29.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:29:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 27 Dec 2026 21:29:45 -0800
Message-Id: <DNW4A29NJGZU.1X208OLIFJCS1@gmail.com>
To: <luob87709@gmail.com>, "Bin Luo via B4 Relay"
 <devnull+luob87709.gmail.com@kernel.org>, "John Fastabend"
 <john.fastabend@gmail.com>, "Jakub Sitnicki" <jakub@cloudflare.com>,
 "Jiayuan Chen" <jiayuan.chen@linux.dev>, "Kuniyuki Iwashima"
 <kuniyu@google.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>
Cc: <netdev@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH bpf v2] unix/bpf: fix wait loop and ingress_skb check in
 unix_bpf_recvmsg()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
References: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Dec 27, 2026 at 08:21 PM Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org> wrote:
> unix_msg_wait_data() has several issues when waiting for data on an
> AF_UNIX socket in a sockmap:

Let's reject unix sockets in sockmap instead. See
https://lore.kernel.org/all/DJHKW8E1F6PI.P3WUIG9DZE1K@gmail.com/

pw-bot: cr
