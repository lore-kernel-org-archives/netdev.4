Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843870;
	b=nvtkrqElzPDpDezjWyfEgyPAZZtA/AX1QjVkRr7f/QEVNfryonXJDlXnkC7pTIgaVoyV
	 FXWq5+Zp+sZhiKZJrr5FX65hKBnNIDoYKugISdwQaWGiiuUSexJj0vb48GOn2JaOIijbU
	 Z3IO3gBzQEx6QlI5jfNpDVnQiqabztRvFD9J00pPTxY0ou/XmGp4qnQR7yDRfs1izXpUS
	 xGvTBnqfcKlnzQTGpilHq94ZKf6jTlYeD2cohyjStNKNTIMxbSOt5cnRluRRu5CBMg9R7
	 RtafueFP82t/hByvKd5E4T1wjioSF+ncLe0dxihaWDgPz9ttzk3u94K8rA6wyYTY0kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AplzvHz7EBKHomgaexiPWDsWvhabQSA+EKZg5mE5SMI=;
	b=aCxC98zdyUaOYVthuAKuRqXBfOCiu53Div2uniP4OrdcGmMDqDp7QimYXasMiz4vdcdm
	 mzSNJ/qwwVqdHfn2dhU4Xt5QfSleqkwzjGYch2QcsPA4fiHczJMycDmaOIfK16xtuq6f/
	 heX/x2aXaGcJkK7LEQKnHa8qjfPKJ9X1qfSXZr8LWSGXuW0Rt2IUurqpjwx6zq+dKZi1x
	 V/7IH2Xa+RlDakI5cmeadEWe246m/FZVUcGDrtodT0tLI/AbOVaWr0BqK0tJFhMJw4RNH
	 xyhO1XH2yArHlbpyUd5hxLKtKuPxJnMg21NpjTxDfKRJ7gq1YipMwQMeYeiADDxPnFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cellusys.com;
	spf=pass smtp.mailfrom=cellusys.com;
	dkim=pass header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=K5w+A8Wb;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C30606A325
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C30606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cellusys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cellusys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=K5w+A8Wb
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so10531245e9.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 11:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cellusys.com; s=google; t=1796843867; x=1797448667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AplzvHz7EBKHomgaexiPWDsWvhabQSA+EKZg5mE5SMI=;
        b=K5w+A8WbavBvChEKCtuD4axgEqz7rBtqT8EpefXJcVac3p7hc1X3DrV5jHjOy/cPZX
         RZbtxuj6uZJa35itLZEGSzJ2jryi8m5F9IvkhvdsgIEBPV9gjlS9wfIzuQrCdy774qF7
         JlhQYLafpTw2+9m5RU72GZkyagDaL0FrWa/OIskeYWai7ChrKr58XD+AwyYlvKDg6wbB
         ks2PuKTYgOvGqy3m93cHKX0YXzOu1wj4SFXevt9Vv2z38NEHCCLyw4Hzpu62V2n+G78i
         nB0DVBcZBQMk8tDsw4dByoz8wMXzaFY2kMlvEFTRdUpc/uKbUWM/5fT02P8IoxDkomdF
         RFoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843867; x=1797448667;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AplzvHz7EBKHomgaexiPWDsWvhabQSA+EKZg5mE5SMI=;
        b=kMjViQUpAkkTlVw/CcdJ31fjHgFOI+jzsYz8rH1XgTpQk4iG4CEbFze6fbQlzQP1tv
         yQt7WpNpB3T75/gGEL8QgNtb9pA8lCEF9uEAB8CUuFsCbQTwDC2NWsgDJ6+3DYzF3THF
         6d/abZfV/PEcyb4TKO+r6ht+y9gVIDPnC9oFwKTx0R3U+ifVXe10xSdA8NAp7Ggr8LYv
         NowfejCNHVvGKS6jQ8sO0BNuCxz5yPrrM4trC2jUcrjrhEiCRBKb2p8GJ0Y8j8mnx3Pd
         k8StXHoDPG10z1oltqZCLj2YIbyagjM1OAvczsAPVARfCtgFEAf+wjHfDiokub9iDCyD
         fCZw==
X-Forwarded-Encrypted: i=1; AL+hErESUs8KyVbeZiKZuBN+2mm+PeS16SmFda7oZ1zjJM9uJeJzDWXc+0kImhJ+7Bqg7UmqTb8x8WY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fLYzD3MOtT0/eFT0ELsW0/PfUornHBmEhN/HlU1mIF4klOqnA
	PCraLpd1pJ5yzSijhisjSNwovW+6K0M6FzHPDn8mNpZcFShlRAqdWQR5qMvM6ai15ZA=
X-Gm-Gg: AZFdTZeoARbRvDuLp62Hddci3l7cf85FGWhF7Lk4HuGHep9zUVJXBO/PoM40IEmf2Ls
	XCnSrAPSxGLjF+pRrgX9gmOfw01cNmI/UpTUJWzfwu0DBr3y+cBremZtrPs8zERJ2a8AU/z9z8r
	7UezJsmSO33NGU7F+f2e5cENkVgD/1apEqhZTSgYEYsTYIYMMRYTRriiiZm5mu7uOqYb23sEBCC
	nSZPgRT73QGxeALzHUsKCucUANCUG8YD6oaOW69qxqOpKph/m5A4igOd0fB5DXhm0jZ2F+ROSuG
	ndKZUrmJQ5qfCXkjj4xt5v8R1oZX4co8ss9TVwNN8S7mummP/JYaZ9Q4qNyPlsK1To59M+2LxOW
	bWUjn8C/i7gdPqwt/ALJrUIVXW9TCctJyQbnAgBy1LXkTbKegKX2K2K4QAqNj8UITYcibVQ1LBk
	5sEaCRl0Qh1nEhfY75VWQPyGMxo8MHZv7IMKwR9ObNmRNqVpa3bJFV3Os1AotuadFjNJ3F0GVIO
	WIbiaJZsbW8nhenkK2h1T0vJtDeHg0mUWEqQZ5GuyFFfuGvEExeua+gaAPMgPf5C8fIsdgMY87m
	jcADs+lZE/BtggGgjUtvoySw2RkA1o7CwGg5QgaqrWaX45OvZjSnJPmRZtBHeoH09+q7mSp6n/u
	BigTm0b1SyE8B7sJ4bijnmnV0U9SdhS5G/NDmsATv
X-Received: by 2002:a05:600c:630f:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bc0ed4822cmr67751815e9.27.1796843867498;
        Wed, 09 Dec 2026 11:17:47 -0800 (PST)
Received: from dscRocky-build.localdomain (ip-83-147-170-154.wfd.metro.digiweb.ie. [83.147.170.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19ff5277sm7679415e9.15.2026.12.09.11.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:17:47 -0800 (PST)
From: Warren Briggs <wbriggs@cellusys.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Warren Briggs <wbriggs@cellusys.com>
Subject: [PATCH net v5 0/2] sctp: peer state after an INIT collision or a peer restart
Date: Wed,  9 Dec 2026 14:17:05 -0500
Message-ID: <20261209191707.3301-1-wbriggs@cellusys.com>
X-Mailer: git-send-email 2.43.7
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

Patch 1 is v5 of "sctp: carry peer capabilities across an INIT
collision". Its changes since v4 are listed in the patch.

v4: https://lore.kernel.org/all/20260928190401.1641260-1-wbriggs@cellusys.com/

Patch 2 is new. While testing the restart part of patch 1, a stream
reconfiguration request still pending when the peer restarts was
found to make every later request on the association fail. The
problem is already in net and is not caused by patch 1, but its fix
relies on patch 1 taking strreset_outseq from the new association, so
the two are sent together.

Not covered by this series: when an INIT collision is resolved on an
association that is already established, sctp_sf_do_dupcook_b() does
not tear down an ASCONF still in flight, as sctp_sf_do_dupcook_a()
does on a restart, while patch 1 takes addip_serial from the new
association in that branch. That case needs its own look and is left
for a separate patch.

Testing. Both patches were tested on net at 06fe740f7bec, built and
booted as the running kernel with sctp as a module. Three sctp
modules were compared on that kernel: net unchanged, net with patch
1, and net with both patches. Each test ran in a network namespace
with both ends of every association on the same host, using plain
sockets only.

INIT collisions happen in practice when both ends of a link connect to
each other at the same time, for example M3UA or Diameter peers that
both reconnect after a link failure. For testing, one was made on
demand: one socket connects before anything is bound at the peer's
address, and the ABORT that draws is dropped with iptables, so the
socket stays in COOKIE_WAIT. A second socket is then bound to that
address and connects to the first, and the kernel resolves the two as
a collision. The surviving association's peer state was read back and
exercised in both directions.

Read back from the collided association:

prsctp_capable   SCTP_PR_SUPPORTED            unpatched 0, patched 1
reconf_capable   SCTP_RECONFIG_SUPPORTED      unpatched 0, patched 1
asconf_capable   SCTP_ASCONF_SUPPORTED        unpatched 0, patched 1
ecn_capable      SCTP_ECN_SUPPORTED           unpatched 0, patched 1
ipv4_address     sctp_diag sctpi_peer_capable unpatched 1, patched 0,
                 with the peer advertising IPv6 only
ipv6_address     sctp_diag sctpi_peer_capable unpatched 1, patched 0,
                 with the peer advertising IPv4 only

Outbound, sent by the collided association with patch 1:
 - SCTP_RESET_STREAMS puts a RE-CONFIG on the wire; unpatched, the
   call fails with ENOPROTOOPT and nothing is sent.
 - sctp_bindx(SCTP_BINDX_ADD_ADDR) puts an ASCONF on the wire;
   unpatched, nothing is sent.
 - a PR-SCTP message it abandons is followed by a FORWARD TSN;
   unpatched, none is sent.
 - DATA it receives in a CE-marked packet is answered with an ECNE;
   unpatched, none is sent.

Inbound, sent by the peer to the collided association, with patch 1:
 - a FORWARD TSN is accepted; unpatched, it is answered with ERROR
   cause 6.
 - a stream reset request is performed; unpatched, it is answered
   with bad sequence number.
 - an ASCONF (set primary) gets an ASCONF-ACK; unpatched, none.
 - the adaptation layer indication in the peer's INIT reaches the
   application with the value sent; unpatched, it does not.

Peer restart: the peer of an established association was aborted
with its ABORT dropped, then reconnected from the same address and
port, raising SCTP_RESTART on the surviving association. That
association sent one ASCONF and one stream reset request before the
restart and one of each after. Unpatched, after the restart the
ASCONF got no ASCONF-ACK and the stream reset request was answered
with bad sequence number. With patch 1, the ASCONF was acknowledged
and the stream reset was performed.

Pending request across a peer restart: as above, but with one request
left unanswered across the restart by dropping the peer's RE-CONFIG
answers until the restart had completed. This was done for an
outgoing SSN reset, an add outgoing streams request and an
association reset. Without patch 2, the old request was retransmitted
after the restart and answered with bad sequence number, and a new
request of the same kind then failed too (tested unpatched for all
three, and with patch 1 alone for the first two). With patch 2, the
old request was not retransmitted, the application got a FAILED
event for it, the outgoing streams were back as they were before the
request, data was sent on stream 0, and a new request of the same
kind was performed.

Pending request never transmitted: sctp_bindx(SCTP_BINDX_REM_ADDR) was
asked to remove the association's last address, so the delete was kept
pending and every control chunk other than ASCONF was held back, and
an add outgoing streams request was then queued but never sent. The
peer then restarted. A Linux peer sends its COOKIE ECHO to the source
of the INIT ACK, which is an address the existing association does not
know yet, so for the test it was sent to the address the peer first
connected to instead. With patch 2 the application got a FAILED event
for the request and the outgoing streams were back as they were before
it. This case relies on patch 2 finding the request without the
transport check: with that check, there was no event and the added
streams stayed.

Warren Briggs (2):
  sctp: carry peer capabilities across an INIT collision
  sctp: drop a pending stream reconf request on peer restart

 include/net/sctp/structs.h |   1 +
 net/sctp/associola.c       |  14 ++++
 net/sctp/stream.c          | 150 +++++++++++++++++++++++++++++++++++--
 3 files changed, 158 insertions(+), 7 deletions(-)


base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
-- 
2.43.7

