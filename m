Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455160;
	b=SF3/obb5Ir4ATtP8xQNgORIvHiiCi6Iyfg8Nf4uUnj/bdhWKnf1Mo7KfvFE9c9MIhPdC
	 kwEX0sslCXVUmKDBRpPvKme1F03fYTBcCHUhkVpDHOA7rrZyKTpmqKAXIMp4DU7vdj7CK
	 0fLjvAKuXzc+VpdgvmtSmxPLC3t0N7xhYLdlfFVN9KcNePJYn73b7FcWKrLiUzwPsXQdl
	 zB3wVz9XClsZHQ9lbo49OK+Mb5ukLs/T0v+ElGLs/rHf4JyzokTfKQsRuZ3ISlRvmldG6
	 rI12BC8ioWv0jkf/7AyufDIW/+7CSUPK0DXpv3A4kuMQTz147xgdK1rwcEKDxA93aoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455160;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f85CdvwpTSQxOZDNjSAltIEld3STmcDc6V6ePdzntW8=;
	b=ap+gh7lT3dK5FBPEzE1K0tl6lB46R7ZoF5zqhbeVMz3kwovIgb9dJeEm2GGLzDy+pTKo
	 cc+saRCQuPPVWilcQ7pZYo/Pp6bNIU2Pot2PA+4kRbgwBjI5fYzOGTgdMjVOggk9coSwN
	 l5gPHsLzujbAFjvDS1tUEQgV7TeG8U2zla7W5zVlndi7EgWCNf2+YkvZCEY3lWmWkRRRA
	 t6J55x4wxAqITG05wj0sxG+XMnXdc6XZZEhBN13OJZn6oapZwlDEgdes7EAQNSBhKZyhW
	 WQag7Hmn+S+vMsncyrTuShrV+R522lfG5OSseEF/9U+sF2FaaFO2hT2ADZ2s9natDOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BH6nhqr2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C914B606A32C
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BH6nhqr2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A57D21F0156A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455160;
	bh=f85CdvwpTSQxOZDNjSAltIEld3STmcDc6V6ePdzntW8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BH6nhqr2RBmzKb65xgLVZ+KJj2/vY/Ce/vuXSTudEaSvkdSIwl92UBJE2CZnhHcXU
	 3HCikSxeWpAMgORawgAewWrqH7eXmwN3MW2AhVvMp62/ZuWt4kzKBwmiT2jwABbZuM
	 KsRQ9qtk45efn0KOwsKtxJ2rXjcSPb7/6mapR759KPYaDCK4WxNmdvhSx25bJA/1dC
	 faGtJqAnIY2GMRYxhxEYLJsHEsxY4Yv0MBsra/0Iox4SBc21/LYULtr5cnXTBs+JUp
	 Xex04SANGk/RdtzF3muM/PxT8flcdrv3Q+TTalQGkJdtRQSBrN/r8Im2WheSzkbvIy
	 EcuG/fN5xuoZA==
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4b8587b395aso23198fac.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:06:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFlfg3mD/0CrTu3OD+VNcYRbviLzvF6G4q28dbh9zB6D2z8HuDgkgmtPxYLfHWupFG4ZSlB1/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYbdzMHIhiBhFn3iKvFCS0wix3TVzqDdrQbBCTytJSne/AGpxu
	5qjeJqIGoYQ8CV08YzpMsqza+WujAfbu+dlsjJi1+NwKD2H2hOTn3SgIVFOKJqVqzLNfiFMBs1a
	vC07Y76ZeB8lH69cWp3a6jbGq4vcXJwM=
X-Received: by 2002:a05:6870:7999:b0:485:d31b:775c with SMTP id
 586e51a60fabf-508c5483c75mr3775929fac.26.1797455159971; Wed, 16 Dec 2026
 13:05:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital> <20261214-tsecr-reqsk-ack-v1-1-de83533e284d@hueske.digital>
In-Reply-To: <20261214-tsecr-reqsk-ack-v1-1-de83533e284d@hueske.digital>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 22:05:48 +0100
X-Gmail-Original-Message-ID: <CAL4Wiio+XNZkaXfy7jESkqi6hgLBzouM6T_CA+_3+zEdhWzx_A@mail.gmail.com>
X-Gm-Features: Aa3M54r7MZqhy11WCj44K9EVfVyzwc_X5Bn5W2LKFLulM-VKxohuAtgHkspWcvI
Message-ID: <CAL4Wiio+XNZkaXfy7jESkqi6hgLBzouM6T_CA+_3+zEdhWzx_A@mail.gmail.com>
Subject: Re: [PATCH net 1/2] tcp: record the TSval of ACKs sent by a request socket
To: tobias@hueske.digital
Cc: Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 14 d=C3=A9c. 2026 =C3=A0 19:45, Tobias Wiesing via B4 Relay
<devnull+tobias.hueske.digital@kernel.org> a =C3=A9crit :
>
> From: Tobias Wiesing <tobias@hueske.digital>
>
> Since commit 3ba075278c11 ("tcp: be less liberal in TSEcr received
> while in SYN_RECV state"), tcp_check_req() drops a segment whose TSecr
> is not between snt_tsval_first and snt_tsval_last, the TSvals of the
> SYNACKs sent. A request socket also sends ACKs: for an out-of-window or
> PAWS-rejected segment, and as the challenge ACK on such a drop. These
> carry the current TSval, which is not recorded. A peer that echoes it
> is then dropped (TcpExtTSEcrRejected) until it retransmits with an
> older TSecr after the next SYNACK.
>
> Without TCP_DEFER_ACCEPT the request rarely outlives the third ACK, and
> the next SYNACK retransmit follows soon. With it, the bare third ACK is
> dropped, the request stays in SYN_RECV and no SYNACK is retransmitted
> before the defer period ends. A client that sends a keepalive probe on
> the idle connection gets such an ACK, and its first request is not
> taken before its first retransmit after that SYNACK, which comes 31 s
> after the connect for TCP_DEFER_ACCEPT of 30 s, Apache's default on
> Linux.
>
> A listener with TCP_DEFER_ACCEPT of 30 s, a client with SO_KEEPALIVE
> and TCP_KEEPIDLE of 2 s that sends its request after 4 s idle, on
> 7.4-rc7:
>
>   before: request read after 52.75 s, TcpExtTSEcrRejected +9
>   after:  request read after  0.02 s, TcpExtTSEcrRejected +0
>
> Record the TSval of these ACKs in snt_tsval_last. The accepted range
> stays between the first SYNACK and now, which SYNACK retransmits reach
> as well. A reqsk ACK that races a SYNACK retransmit may store the older
> of two TSvals; the echo of the newer one is then dropped once, as with
> two racing SYNACKs today.
>
> Fixes: 3ba075278c11 ("tcp: be less liberal in TSEcr received while in SYN=
_RECV state")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tobias Wiesing <tobias@hueske.digital>

Reviewed-by: Eric Dumazet <edumazet@kernel.org>

Thanks.
