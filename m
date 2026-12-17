Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797481518;
	b=GuI1iYrgj6CLV3gRdr1PYHxIcsedfO6ADdtH7aQUezOwxiPuZcznQtwqzIIlbAQa9J/J
	 B66d5uBjEtN5ZggNUqAKR20BmC34gLAgJY7OYwKt4RefhdUIuJZukdYcmbb+CMTBnItxh
	 TumYSXvLSFdSkdWN3AhZ9y4JWHeHvxFi9KoO3mnmv427A8Sz6SGSqNafDDoH/uYuq1SjD
	 mnv0R5aS7VJBcT4cGHOcGacKOSaMdL56Jn8eMK45xr8aFcKSw/8/l9DKeZvHzdD/QZYHp
	 gh9aOJlp8gS92/qKGnPwxeAcWZz6QJgpvoS6eMWqC/PmPwYIgzdZ8r28UBoumz+wFaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DTmiLxdARpENYTq0FkltZ1p61v/IhHdKzBe1mtDDchQ=;
	b=piNlaIaBqBXeKeEx6RDM73WR9QEbW4OMnA4iTAOpjWm99LE1QA6QgIP4JGLTpRhNPjo3
	 olS6SZVP+Ja/NQYV3zyf8vMFo3gfhryYLBdSI6tFrJyL2SBW49kt8od61lYjNxqgSe2DH
	 ScvkBelIQrEgYV0LAiTpwDpPgWI7Cm5W6vY+N4hYbpQXyE1yI8i5YuGQkK6VnjGawpAyS
	 MOTx5UvLxnUIa5t1EzxELsPTZUlkwk17XmoXil66YQU3xlI3lWBedpIdbD9qpkF/QcxNE
	 rUF1mwYimPeVSyEy32cZu6B61dJV63nSTQY0VIZn3K+/2wTzNrde0OQNqRq97hCr9Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CGNVCrfv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FA1606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9FA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CGNVCrfv
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-560369c1dbbso165721cf.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:25:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797481517; cv=none;
        d=google.com; s=arc-20260327;
        b=cdtlInGgH+Ub8VZj3NShopog4nMCMAXyfz7SosU45JynHusJOB+TCxm5xY/QUAcwp3
         di/9PjFfbE/VzATXCyx91gNFrdSpnCitnXe5/1SHeO/YcVS15ByOq6jxvEPf/WEoUK65
         WEQiWmvoLGasZuILLZRZ7GwGdBhsQ1FE/hKNt6d3fAgpQwGiJp+rgNtM3CNHqnzYhLTY
         cd1yewsrCHdFtVA95dOy5GvZ6NdeGEqS4RYOe2350pyHaEC0g8SZ8J9NDda+yGlrfYQS
         FxNUw83brMvyIeflVxdWBKl6wj6eIQN+lQpDkHq7Gx8pagYlXzRC6LEQwIigaLkBlU/U
         jr9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DTmiLxdARpENYTq0FkltZ1p61v/IhHdKzBe1mtDDchQ=;
        fh=JupsyHbqpGRdjSGB0bbheMpo1UEx6Aek7wN3pSu7VHo=;
        b=PpjV6qJrLqKtHsH4KI6aCgwKe0bndudrKs2i8IrqCI8Ua5bekrKDUPjY6QdhtYuI4J
         1zkOJvuwG09s4QbYwVKfr1czNvuInxkXFDsJ1ZMjlwZvSUcAOHjkDcXqbXMcQCv0EUxh
         uQFmT0+S44Xp6VlacEdKBHa+Azhsvtu7lrXT6JGv+UlN+gw+n0TBh0JChLNF2H9wbXHU
         +voVvT3hLiYiOQZxwsJclzulQqYbcygltYjGKhj0ageVSy9ELCSOpzBPSL7xMscxJwSb
         hx3Pl1nubWbDZfD93swMkaGIATd+CV/ROFj/2ld3gclsf77pCHlzs3AnwBD3l8eUszZ6
         7jug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797481517; x=1798086317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DTmiLxdARpENYTq0FkltZ1p61v/IhHdKzBe1mtDDchQ=;
        b=CGNVCrfvICY3r8kYObXq5H+PZuNG8Hm6Rni0wKdJRyFxTcrQACa4vQ+RQ3or7f2mv7
         G0EDq7P4sR1IiZXZAk4iMpMQ+riE0bwYPNirGCplD2rhJQFzG6WNT/ahcGWBFwfOs695
         YYBX/WoFAnjUQNYXTapDlhGjTnBlPGJlFOg5FTCrRGQteR5QHwnr8BASFUANrdgBZkRv
         dB6ASjAfcF4KZsOBDX52Ixvz07LrbDUcSlRN6AkWGGxtuqZEMhbcWxE2niUFk1eVcs9w
         xFCbal5OvRcCv+wYx2NNFTKSTwNMcQrP8R8nYG02iXeXcg17mXY/bxqNccY1YJgmHVZ3
         hy9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797481517; x=1798086317;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DTmiLxdARpENYTq0FkltZ1p61v/IhHdKzBe1mtDDchQ=;
        b=uncFMWDD+49gPfwMrCSh/pJVekTKKUFx+OftDxCW2EyShykhxPDX4fccGF0ikHMTE9
         2CL7TvICI+SxMsG3a0/6qdYFVnTLafB7JvEL3qVe8gYNgsgEArjtOqVn/8u2rFEHx4US
         zNRoxBfQYknQVu8AvtKJUWGj1d+oDsVk4/iQMYD+X7unzFXCJ3hKkB4gjzNb9fOR11SF
         7o5ilIXdbNeWtXCesI/lLy3VxYQQ7E8JuvvZ7p77F5oGd1rGau8fkWlQ6kqG5Zokzr6n
         YRCGTfuEii+VLWTaEsJ4cFn9sM+3oRjo6UIEst90h2T8tJZCzHy6f7YRCNjZcLO6pQwE
         jBog==
X-Forwarded-Encrypted: i=1; AL+hErEnmeeLDtUExn/PU9f+Jn6ASIdbhB5lsXA7O6VgpgRMbrL0G5oI3XMjTqt0+TArxw0QfFhdM2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOlXamn9EYldqQLvpRX72GMHw0qwmyHTxSremDyW6cxNjg+ADl
	FrFBprzsvXNeOBNqqCJS21xCcrShsXrkLT9qTeFWi1B1LdFBqnh9WO0+Z3GBycKH96y45aYo/Dp
	YSgFUV/PJpIT/NFZdEIs1n6vbWMvNKYUSCN68hzcq
X-Gm-Gg: AZFdTZdVXut0mY487LbRyEwP5GNzCLh+tNG4mS0+LqBrgXyQNztFmKHGQfQsqoUpPHG
	7xcbG4AqzbGeLseFKcs+84X2QeS9ecckNFNJm4A8k0u2IW0FCRFAmz+EGYPvAokexAs5rqYYvde
	zWqxbtYG8EDl+tc7j4lr5u2Qp3vvLzevR6kW0n2vVf1kX8N7tXc+5sRxH1fm7ERQy+wyK5Gzs6j
	5zx12XV7kq7RFFDgiVVwH+xvsfxW42hjqzu6SmJKYV6sFxmuDfitmam9TCTIjSUFcTsStEvpKXx
	x0Ka2PoCVZwN0K1JEAtrQeAUwF37cEJ/V1eC3jIVkdBwTqZG9Gh2EN20QjnQTJWs1wom69gPviu
	fOTVzfg/boWIQE7OULX9sWB9RGb75+8xDkK9fvtoyhzXEYSb2A5vW0BaqmQTElYK9An21iXbC/P
	QMhGI1rWZrus84joaQMWoqYBEiHMOrSLGArcVzVaB3Vyg/YLjJOxlBsax/p8oI/y+YKqa9Ag==
X-Received: by 2002:a05:622a:260d:b0:55b:ab4a:6fad with SMTP id
 d75a77b69052e-5604a1c898dmr7260941cf.9.1797481515948; Wed, 16 Dec 2026
 20:25:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217034734.253531-1-jmaxwell37@gmail.com>
In-Reply-To: <20261217034734.253531-1-jmaxwell37@gmail.com>
From: Neal Cardwell <ncardwell@google.com>
Date: Wed, 16 Dec 2026 23:24:58 -0500
X-Gm-Features: Aa3M54pz7gY59A23AD9eMut4Kvinnbg5E6oyjUKhsokseMoAChP2rAEihTk9IXg
Message-ID: <CADVnQy=D9n4z3CpU0GAVAyh8fQmUd_=+zR=Qr7LMnAXnAx7tuA@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix tp->retrans_out leak after non-SACK undo
To: Jon Maxwell <jmaxwell37@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jian Johnston <jian.johnston@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:47=E2=80=AFPM Jon Maxwell <jmaxwell37@gmail.com>=
 wrote:
>
> tcp_mark_skb_lost() only reconciles tp->retrans_out when the skb is
> already marked TCPCB_LOST.  A spurious-RTO undo, however, clears
> TCPCB_LOST on every skb in the retransmit queue
> (tcp_undo_cwnd_reduction(), unmark_loss=3Dtrue) while leaving
> TCPCB_SACKED_RETRANS set and the skb still accounted in
> tp->retrans_out.

Thanks for the report and patch!

It seems bad to do an undo operation while there are retransmits out
in the network. That's because, if some of those retransmits repair
actual sequence holes, then that means there could be real packet loss
that the connection never reacts to with congestion control. That's
why tcp_try_undo_partial() checks for a non-zero tp->retrans_out and
bails out if that's the case, rather than actually performing an undo.

Do you have a sense of how the connections are performing an undo
operation while there are retransmits out in the network? Do you
happen to have traces or packetdrill tests for this case?

I am busy with other stuff right now, but will ask an LLM to try to
figure out what might be going on in your scenarios, and write a
packetdrill repro test case.

Thanks,
neal
