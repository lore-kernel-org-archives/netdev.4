Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436251;
	b=mSPb4THDymmP2w7QGnHZZxh445r9qEZ0tVfSg/+ZLeIuWKmRsUbJNOcxPdb9Xe98Tq0Y
	 dbLNXf7GiKhtZN1KDgQkbIhtx0GI+FvBSv0+YF9MqHNJWgJTu96ozM+EPRxDNWGBLPugR
	 BSUEOa1UaIISJtF/wresukDSWMtwHJEQL60aeSCivKp+okksS/3/VNodsnZjEezKQ8cEa
	 guG26foXKVZkrZU5a5HRys+kaYP8v4j7hQp1prCQQ4p9WvTIxwmQCl7TUZ9oYEpmqDmwU
	 Ml2feJSGh/JmApv+S+cdw2zwvpgr4VLp97x76+7gHxdvLc3J95LhSEM7I9SnsbfgLDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436251;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=e+Mf6TR9aKwn0E+8GY+HB1zMAQSHcDRyTro9v9r/uyQ=;
	b=2B8odOR8jFn4XBT3WHjt5YoHZruntTDrZt0TFePTnYXHUBQsANLJ2SE4zPI6/2gs7dlY
	 aFlR9uA98xVMfDNC9jJOC1+uPpnSxK2iq7MwmCWI8siIbYyOefgGTgvHMsPvj1oVH6Jf8
	 wbhASTa83uJxLTdZXufqwETvjrqzt7Va+jKDCKJ4yrr6FGJm1q93MJ6/3R6aS0X2v/HhY
	 K5Q7m7ms905sHxif70Cp+O4SxKvlQ+qrPGgACpwRuGwZkoCXU9DpGJVAtEqBo4v890EwX
	 678CX8YKSaEBhiXt7JZ1HhAUu4pDHsY5ahLdAjOLV+eM5jAt6bCNEjknvgOnRbgjtzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gs57ASfi;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2943606A6BA
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2943606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gs57ASfi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6087C4E419E2;
	Wed, 16 Dec 2026 15:50:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2AF1260887;
	Wed, 16 Dec 2026 15:50:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 78A4C103C1F7F;
	Wed, 16 Dec 2026 16:50:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797436244; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=e+Mf6TR9aKwn0E+8GY+HB1zMAQSHcDRyTro9v9r/uyQ=;
	b=gs57ASfi8zor7qiN2+rJUQ1JQ/tnOpX16mNNWLrm8+OPcaH7O4xUN4MaoOB38eG9Kj+8DY
	1H2oHL1HKo3iQ1/YyR+xLbNt0l9UWvHSyJuGTkZ19DBpE/Irhuj3jIhPPzCdSKt6HkChB7
	x8a1XMNDhDdORrIcQacspwOcXo0uBWf03SEEvlRpdgsaAyZdgtHnrURjGm/J+Tg1pbmvIb
	FlaNm3Yrv6CvPegN+VLA3Lo+1kj2eYCDnXjZ/JA/q+9y4enw0/krocZ7/LPausmcYKhdrO
	qsQ5ZVxTKhFr9N6l+uQgH6PCyTnn/6nG+Z94m44iHusOHKF8kAFKi9ZcothkCQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Alexander Aring <alex.aring@gmail.com>,  Stefan Schmidt
 <stefan@datenfreihafen.org>,  Kaixuan Li <kaixuan.li@ntu.edu.sg>,  "David
 S. Miller" <davem@davemloft.net>,  Eric Dumazet <edumazet@kernel.org>,
  Jakub Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>,
  Willem de Bruijn <willemb@google.com>,  Simon Horman <horms@kernel.org>,
  linux-wpan@vger.kernel.org,  netdev@vger.kernel.org,
  linux-kernel@vger.kernel.org,
  syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com,
  syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH net] ieee802154: read the socket state under the socket
 lock in dgram_sendmsg()
In-Reply-To: <20261216064849.1146964-1-zhangjiayi1014@gmail.com> (Jiayi
	Zhang's message of "Wed, 16 Dec 2026 06:48:49 +0000")
References: <20261216064849.1146964-1-zhangjiayi1014@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 16:50:37 +0100
Message-ID: <87y09p6x82.fsf@bootlin.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 16/12/2026 at 06:48:49 GMT, Jiayi Zhang <zhangjiayi1014@gmail.com> wrote:

> dgram_bind(), dgram_connect(), dgram_disconnect() and
> dgram_setsockopt() change the state of a datagram socket under
> lock_sock(), but dgram_sendmsg() reads it without the lock. KCSAN
> reports the race with dgram_bind():
>
>   BUG: KCSAN: data-race in dgram_bind / dgram_sendmsg
>
>   read-write to 0xffff888100371bd8 of 2 bytes by task 18081 on cpu 1:
>    dgram_bind+0x50/0x2d0 net/ieee802154/socket.c:503
>   ...
>   read to 0xffff888100371bd8 of 2 bytes by task 18073 on cpu 0:
>    dgram_sendmsg+0x3ae/0x780 net/ieee802154/socket.c:678
>   ...
>   value changed: 0x0007 -> 0x0006
>
> dgram_bind() clears bound, changes src_addr and then sets bound again.
> This affects a dgram_sendmsg() running at the same time in two ways:
>
>  - If it reads bound while bound is cleared, it sends the frame through
>    the first IEEE 802.15.4 device instead of the bound one.
>  - It reads bound and src_addr twice, once to look up the device and
>    once to build the frame header. A bind between the two reads sends
>    the frame on the old device with the new source address.
>
> READ_ONCE() is not enough here: bound and the flags are bitfields, and
> src_addr is a structure that has to match bound. Take the socket lock
> in dgram_sendmsg() while it copies the socket state into local
> variables, and release it before the device lookup and the skb
> allocation.
>
> Fixes: 9ec767160357 ("net: add IEEE 802.15.4 socket family implementation")
> Reported-by: syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=ea5147c96f50d27d3f96
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

That's a lot of churn, but I don't have a better altenative to propose.

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
