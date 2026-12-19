Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668271;
	b=2PwB3iuN3wWoyvUSyQN4+FOn7cRm+78YCwg8iwpKxiYoWfRlgsa/hEX4t6d5WsPm3yE5
	 rq/8ch4zIad5xXI1ncj4Hl8zFgs5GKWqJo6TFIHERUOalWGFF5kjzjgCXXHAywH0hTw5K
	 dF2biuryntqrSfeME+w43OGMwKf3QE/nzJGQ4Kju3kjTQdnrnosdt3RbYd9mdo5I/weaE
	 syBnWCUxvSF4VcSEk/3NBSfmaiezWSC8vB2ViwkxR9yMSQSgXIQBJQ+DwcdgkpCjM99l4
	 v+/mZaSu/1cUaBmKe3y0IJRj2+ZOzEN99yGfwJgOYzAc9/MLrukAav0GQf4GUnG1A1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668271;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Bjnic24A4IvKCrRR0rrrKLRmhq+x9Gi0UZ1izWOdIZ0=;
	b=hbHPxK0JipQ2fH+SPiXtcFuuSBQXc3svRrXdfyYXXZJqpkb0G/KwnAPB522k+dqjJzTz
	 IfeAXQ5ETADqlDVYT2FaAbY+j/XcCJgYxRhEMDUkmm36Hp1aAasly4/YLJD27yArJuxUJ
	 v5uKi+dS+h4WqiAfCp1rEDHQRXUCIxKIZr6IsiXj9IO/ldE8q8h5iH4zpkFlbbDEHl/69
	 hCY7h2PrXgtKtG7mmDxd5H4X9KOQFP/O4e7BgO/QOT12ZIQIHPmXdZprgSoQftedqnACO
	 4RM0jPLGaOqloJauXwTP3JKkteo9VWeIeTmaC18mf6OAi33D1/7jFVetiwlrUPQC6EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="AETJr/I2";
	arc=none smtp.remote-ip=109.224.244.123
Received: from mail-244123.protonmail.ch (mail-244123.protonmail.ch [109.224.244.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790AB606A338
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790AB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=AETJr/I2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797668268; x=1797927468;
	bh=Bjnic24A4IvKCrRR0rrrKLRmhq+x9Gi0UZ1izWOdIZ0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=AETJr/I2HwdJ9ui0wwGhKhf0r9a1yRPkxKynjyOs64ie6lXLWaQTbY2zSekmGG8tD
	 yClVF6zmZAB745s0eRTfAK8STfvHThM4V7ct+ZcUhzLzTfNLq3z6joJHY8Epj+g/xA
	 fW6piA8hQnjCpxnEamitDVcWSSPn/WyHMAHuQGRYLX56wR1sFmqDL0UBQwdUR8uxA+
	 14hRsWRmMIBPfYVbJdvTMeJsUfk8Kojy1eJf0MmfXaFH+CSZPU7mTf/+HZPodGbo0N
	 AwsUNOzfgJapBo3mu2ZqpxnlXnsS7LkhVWs+HV7DoMfUaY/HGiEXNbQFMWFs6J34XC
	 rctK0ulZ00JIQ==
Date: Sat, 19 Dec 2026 08:17:43 +0000
To: netdev-bot+sashiko@kernel.org
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Thorsten Winkler <twinkler@linux.ibm.com>, "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Alexandra Winter <wintera@linux.ibm.com>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-s390@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, Hidayath Khan <hidayath@linux.ibm.com>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net v2 2/2] net/iucv: do not count the SHT frame against the receive window
Message-ID: <20261219081738.3814385-1-hexlabsecurity@proton.me>
In-Reply-To: <179359485562.3131.14348679558796943829@kernel.org>
References: <20261028-b4-disp-dd3e4ebb-v2-2-3747658d59bd@proton.me> <179359485562.3131.14348679558796943829@kernel.org>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: c5e49c0d68c751412ac8c92734192dcc40ff0fff
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Mon, 02 Nov 2026 04:47:35 +0000, netdev-bot+sashiko@kernel.org wrote:
> Is this state check serialized against the over-window close?
[...]
> Would taking lock_sock(sk) around the state test and iucv_send_ctrl()
> close this? message_q.lock is already released at this point, and
> __iucv_sock_close() already calls iucv_send_ctrl() under lock_sock.

It isn't, and the race is older than the patch, as you say: net sends
the update with no check at all. The check is for the read that comes
after the close, with one reader. Measured on QEMU TCG with an
emulated HiperSockets adapter, not on hardware: for that read v1 made
one attempt after the close and sent nothing out of the adapter; v2
makes none.

I ran your two-reader case with v2 on net, with a test-only delay that
holds reader A between the check and the send. A does read hs_dev as
NULL, but the error is -ECONNRESET, not -ENODEV: the close left sk_err
set, and sock_alloc_send_skb() returns it before afiucv_hs_send(). A
gets -ENODEV if B reads SO_ERROR first. Nothing goes out, and
recvmsg() sets IUCV_DISCONN on the closed socket. net is the same,
plus the WARN.

lock_sock() around the check and the send would close the race on net,
by inspection. But 4/10 of the locking series [1] takes lock_sock()
for all of recvmsg(), and on v5 the same two-reader run shows no race;
an inner lock_sock() would have to come out there again. Alexandra's
iucv_sock_kill() form from 1/2 keeps hs_dev set: no NULL, but the
update still runs after the close. Details in my reply to Alexandra on
this patch.

The pre-existing ones:
- backlog_skb_q: unbounded on net and with the locking series, by
  inspection; not touched here;
- msglimit lowered after the SYN: 1/10 of the locking series refuses
  SO_MSGLIMIT once the SYN is out.

[1] https://lore.kernel.org/netdev/20261203-b4-disp-8029c32d-v5-0-0bce531e2=
0d0@proton.me/

Thanks,
Bryam

