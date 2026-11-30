Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059343;
	b=G9fPRkDOCN6EoJMeswFdUJX5BSEHX8rASS581HqKh3gAztYcAa4vcutGS36Zidp+iCcH
	 ksrZHZRyp94w4Qb+bzEh0dSZuVj5EoO0fH7V/XSxfG1v4FMEwXAO6nfRi7lRkO60C2xob
	 7qyteMY7j+7fPsLxYk0CPO55t1NIwF0Z94LLrlD4T/dJ0yB1LkPGSdEn0CGjFDk0Rv+N+
	 DBJtkJLl6zmc3Un2B7krmfyPOdwE1obi3sALn9MMwf31PmxlE7bUSv9FjJbVEbSvnl5U8
	 c8necuNNt5+BrMRzARomdU3kRo9rB+wiwP0fiUWHAFdMsP3UN3sGg0zdMP39IbGBxvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b+SOk29iP/aRestSPJUi7YUG+85lA0MjUrFfbdVp/ns=;
	b=iieJjr59R8BBn86t45f/6a5kTIp0NaSIW1ddKMY7wumaPJT/wJ56l2H4lGYe2j5rvoa1
	 5Jw0FMGLxzheo40izF19uRIB4vpRmkUFJT4pbb416mjutvbZ2zBfJbvTEjFTCAFiw7UQ/
	 GJljiV5HfeEkDkvgvqw9MmYzsq5YFWHQ+IafQOaxmZGdccdCjvSc/o1IOWalsC9e/6Md9
	 G1tne1olyXHv3atNJovVZvk71L4uPxciggnjdIKezuCttT3vY1iM7e8DTkOQo//m/DAVh
	 uSjpnpYZtNji15K4Fbx+C5bcNUGqAC2clbbpkPHE9zZjMvG427R8QPLRrPT1CE4bT+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gvraGtva;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E3A60A2635
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E3A60A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gvraGtva
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94965745d92so1055814385a.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796059342; x=1796664142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+SOk29iP/aRestSPJUi7YUG+85lA0MjUrFfbdVp/ns=;
        b=gvraGtva6WHlQkk+s16jQaTX4yeYIvoG2L/R8RarCRSjNFTbMpUph2121Q6hqXxpUC
         ZD7NuQiOBiGaD13IRfOC9+WN1yngEUKZ9CECg3GN1UUibqA3H0bI8PD6FF9nsP0Plvq7
         wEYJ//r5wshtsFO+3u0q401pjtE3U72la1S1sVccgU/bUi75sIzKkP0iEPof8nYrvIbF
         ZJcRwPcr3tw8EVT95JURHi6EnZJ5DUURt32cDJFmCbuYVb7Xhl/0etA+t80kayzcRNE0
         P7lZTYr7qLSqbv/UPk5uZdewOmEPpSqtdcckqougCUyPiXO9iWxGEUPPZ5AKzwm/Y5IK
         /0sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059342; x=1796664142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b+SOk29iP/aRestSPJUi7YUG+85lA0MjUrFfbdVp/ns=;
        b=df+O3HSnsrcyJfXyrmRA3pchrvgSKEhDCzg4IT4qrd16plS3FH5CjAAUzRdLfbTMvX
         X/Cu4d7/SraniguVDQV8R8xaCRKtOiM0mgaldxST25DeS66FVz59VShjRVHPR7aVb2nq
         CESYbEbaArPF+IculHQ07V4rN/vP5sAihuhrNhCknaq8dwOnFjI2rXnz1ANXyAw9y55J
         vOFzqdFSyEV+Tn8ha+KCoho446YrxTJqsmzcbhmq89LRvZBt0xtuHE2jV/PstyJgSiH4
         0YCcRzcSHAFPsh5u2Arba/M8RxrTmAiosmAVB+Kka2te9QPezyiCaUJdDVuTHnOX9u9q
         a4xw==
X-Forwarded-Encrypted: i=1; AL+hErHVZ5vvaLXseauaJhGrScNHf418IrIg1G9nd/WiCKtLoWCBp1ORYmNJJOoJ3VCaq/ISMCZKVIE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KAEYIK/OvcpphX+8Ofad0/ZBtzc683Dlb1qttXg5B5ng75NIx
	7VayWXDC47llR4gUYbAKkT2qwnQe5SNSAr0tyQu+jhfOlJB07p6r+X5NqtKaH7VssOk=
X-Gm-Gg: AZFdTZcsNN9wYq3wAsv8XRnZzIgg64jssEgqzTEucfLI9pWUDwUYgqb/oC8vvQ0ypUu
	4k8ZCvqLo7SJ0XOsHz0zwxnY00YLFVZDKvpPChQwLAnqgp6ehbCl+gt4OlZIoI9cLmFnJXJggCZ
	Mi0FLZO0Fk9M8fynYBhP25snmeeBiRawxWq4WfANTABLU/DfIe7VQyZDX/RenXB1Aay2Fkl+8f0
	mAC/C3qKykjZOCVM3Ek7ZWEbxGCYDiB15vRIvlOyBQpiBl1iTr+4WoISz6iCsezxXOLtn6bVwx6
	D0eB01BkRQmqUtf0AxOT8lON+GPdf/PAEnHURUOmO54AMpv3c8CeVRmGFuZh0f13ACt7c3lsm/A
	o5UyDTTwRAvGOHh3uto+hoF0zeJLtWBYiIxePHFiEBCqcoKnzaNKJxQ+pzRCsuQHWePOfatn7vF
	EZvag4Sb5BPAqzZgVnaXjZkvGYKSd9HmbKb3+eaDhDHEmJdO0n6shIekdyMXpz7NmcfYNyeOIOp
	Ke/bFNwL9jjP+IoKzDfe08ZtDzQovqjDZZh6ei70LR8CzDvud+41ay1fJarZW7YCRgo0I2eCEpl
	1DCxMrspPfylgNXq8ku4Zw9+WFb6UmgpHKT3ccTySrsr+8rAg1itkeHqr25/QbUAGDBUwJyF95/
	hOQ==
X-Received: by 2002:a05:620a:40c2:b0:949:5db7:b32a with SMTP id af79cd13be357-949ba9be85fmr6140842685a.43.1796059340863;
        Mon, 30 Nov 2026 09:22:20 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb031601sm2587695485a.6.2026.11.30.09.22.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 09:22:20 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Jon Maloy <jmaloy@redhat.com>
Subject: Re: [PATCH net] tipc: don't set SYN on multicast from connection-oriented sockets
Date: Mon, 30 Nov 2026 12:22:19 -0500
Message-ID: <20261130172219.69694-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <AM7P189MB11375DA66F9F1585FC19B774C64E2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <20261129144901.90934-1-bugs@stellman-greene.com> <AM7P189MB11375DA66F9F1585FC19B774C64E2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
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

On Mon, Nov 30, 2026 at 04:01:57PM +0000, Tung Quang Nguyen wrote:
> I do not understand above writing.
> Can you demonstrate by using current code (what functions, what lines) ?

Sure, this is on net-next f89726ffabef. A SEQPACKET or STREAM socket
that isn't connected sends through __tipc_sendmsg() (for STREAM, via
tipc_sendstream()). For a connection-oriented socket, __tipc_sendmsg()
sets SYN in the socket's header at net/tipc/socket.c:1463,
msg_set_syn(hdr, 1), before it looks at the address type. For a
TIPC_SERVICE_RANGE destination it then calls tipc_sendmcast(), so the
multicast goes out with SYN set. A range send doesn't connect the
socket, so every later range send from it sets SYN again.

On the receiving node, tipc_sk_filter_rcv() hands the message to
tipc_mcast_filter_msg(), which puts a SYN message it can't match to a
sync message on mc_method.deferredq instead of the receive queue. In
my test the first range send from each socket got through, because
tipc_mcast_xmit() also sent a sync message (tipc_mcast_send_sync())
when it chose the multicast method. The second one had no matching
sync message and never reached the receiver.

> Can you demonstrate by using current code (what functions, what lines) ?

The patch changes that one line to
msg_set_syn(hdr, atype != TIPC_SERVICE_RANGE), so a range send no
longer sets SYN. TIPC_SERVICE_ADDR and TIPC_SOCKET_ADDR destinations
still set it, so connection setup doesn't change.

> Please show me what KASAN reported ?

Nothing. KASAN was enabled in the test kernel and didn't report
anything, with or without the patch. The problem isn't a memory error;
the second range send just never arrives at the remote receiver.

> Definitely. I need your reproducer to understand the problem.

I'll send it to you off-list.

Andrew
