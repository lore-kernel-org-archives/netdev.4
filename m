Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054669;
	b=Vwql97PWTyhFgOPrTxDtdhabyzfrYjwOW9o+Yk/4z759ov0sQJZ5PM76hSENdYhTSHuI
	 tvYO4FoSqVXiKMN+NbVdBDaoaWkLJxGTQKiX+Psx15DPRMOr9u0U77nORwhurGIFtTut9
	 jFmwTGEoOX2hi+cy1S0Zbj9yhj9Alqk4Np5EFh0UW117VSygMrXYps3bOKt8zqnTsv1Xe
	 3ru9wJNyfIMggIl5YXDKjTRUkdlJ2PkmgiK3Mjia0ZipnNxzgsBI7T7xFohXSyebU0dXC
	 JDbcuHzxsh/IxoCZHA52TXoNxJ2ZIeZHsoCqJv5VLIIgzMdxulzcT/fFiAPxwqq6CnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BpDlTqzIAGnuCypPSGcJAfubD/BolyaPs7djSOI6Mig=;
	b=rMFARD8O6zwOFUvh6dC8a3JJ6JayJZuegxwZPsBRv11xkA6KLz+ShjKM/jRN6dRzQE9n
	 5yCtcdr67SQNI0zhasLHLb0SRlO80jdVFwrkvwVGE6zq3Q26a5w058m9+7GnYSOxrYJEf
	 84mv7FsdZsD3PHFqBvDdFjP9dc9R/81uUiQT5TB6wMQ2fpT1AiMcIPd8DR6iFd5TmskSh
	 lcu/5EiTXioynantaV+HHtOhADgp1XxFSD9j9LQV9uEDBxhSNiUUdyDGbPMO5mg3pYP0p
	 tiDkH5ch923llDkQgKTjNoDuiym34QvXEWfegsXct5wfdohDQAKy5smgusM0u4t+xKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mEFAPB88;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0A9606A335
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D0A9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mEFAPB88
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so22111045e9.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054668; x=1796659468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BpDlTqzIAGnuCypPSGcJAfubD/BolyaPs7djSOI6Mig=;
        b=mEFAPB88JFGIRgg9Oy7e9J64lOfKjy5qU7Q9i5z9LUgfLQhzuBYeFZlP3h5E5zZxaB
         N0s+hjNP6FOi8oEseWkRvpjFOTbyiFObaLOl4byklDUKzAVbUIvOKhyCTmUNbugjcnEY
         l3V+pkShISyJYayI89jwicX6Tqyt/6sPgpnmCysDfxoEyLP9KV/gaMoy3vE9evyz6o2m
         ve6/Co/Mer1B9HqLodzDYTNlPB1ksyM6ZY9Wv7Q63Uue6f0kDGge0U4sVOf2mQ16d8V1
         88BosKtSoJ/7CjfBY5dKfpyVK0yYAVUuSkWjBFnGlyWca5ELkid59gRVVcIMZZQSV16j
         hpag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054668; x=1796659468;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BpDlTqzIAGnuCypPSGcJAfubD/BolyaPs7djSOI6Mig=;
        b=KM4ruMdlS8v0g+uubCeef+kzTjPGTyWkwh9di2tzpC7+JXT0hje+lBRvo3+ZJYibpc
         29o5HuLVx7Y+jhVE3k9JBgFQnWkBkGMfehg+VdOZwIItH7z6YS9eTz/S+7htbruY4Tnt
         UpIyuhPlUidkCvmcqCzd2p9fRPTdrlPmu+2ATy2GZ5TmT9oWYLuvOcOK3y8ifdvz5a4G
         CtP5d+TMmZSNXDit9FCDoMLVB2GW7Brlh3F6fHO5ZQEf5lOoNpPClcxmdqZezH1E88NV
         i6DunwY4hjyDo6a0iwOWdpkzQgaa+ULxmN/6maqc5GctaZ1FAZTILx0iEjk6sv3/y1ML
         H9lA==
X-Forwarded-Encrypted: i=1; AL+hErG4z3+vkvth5b3a9RYg/EqATiYpBMlbVPbxWBJOlH4LGa4inirwvuN+x5FxSBdUGHHjxkTQxjs=@vger.kernel.org
X-Gm-Message-State: APuU4Z98HtTDiSqReG29ChyDkBj05JrtAM+hOhI1/aVD6ZXMhv4R4qwf
	RG1AzqA27tP8o2EXXzD+dBA9ZZN3Vd5zsZhhFPjwCxBmDY2QmUB9fOFNKbZA0UKbjn53jyeA+w=
	=
X-Received: from wmoy16.prod.google.com ([2002:a05:600c:17d0:b0:4a1:7a50:46c9])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:a085:b0:4a2:526b:d410
 with SMTP id 5b1f17b1804b1-4bb8881092bmr691742865e9.13.1796054667317; Mon, 30
 Nov 2026 08:04:27 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:26 +0100
In-Reply-To: <179577046722.3135.9189478439176832766@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261124180604.73257-1-dmnk@google.com> <179577046722.3135.9189478439176832766@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130160426.2652203-1-dmnk@google.com>
Subject: Re: [PATCH net v2] net: avoid clobbering active cork flowi union on
 datagram connect
From: Dominik Maier <dmnk@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: Dominik Maier <dmnk@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, netdev@vger.kernel.org, 
	dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 27 Nov 2026 09:07:47 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] udp_sendmsg()'s connected fast path does not take the socket
>   lock, and it still sends with whatever is stored in the shared=E2=80=A6
> - [High] Finishing an IPv4 cork on an AF_INET6 UDP socket connected to a
>   native IPv6 peer only calls sk_dst_reset() (include/net/udp.h:429-432).
> - [Medium] For non-UDP datagram sockets, __ip4_datagram_connect_corked()
>   (net/ipv4/datagram.c) and ip6_datagram_dst_update_corked()=E2=80=A6
> - [Medium] L2TP UDP-encap transmit still uses the user tunnel socket's
>   inet->cork.fl as its working flow while the user has frames corked.
> - [Low] The comment "Throw away all pending data and cancel the corking.

Thanks, all five points are valid. Sending v3 with:
- udp_sendmsg()'s lockless connected fast path filling fl4_stack from
  the socket fields instead of reading shared inet->cork.fl.u.ip4;
- AF_INET6 UDP restoring inet->cork.fl.u.ip6 (and np->final) when an
  IPv4 cork completes on a native-IPv6-connected socket;
- l2tp_xmit_core() skipping transmit while sk_write_queue is non-empty,
  alongside sock_owned_by_user();
- the udp_v6_flush_pending_frames() comment kept directly above that
  function.

pw-bot: cr
