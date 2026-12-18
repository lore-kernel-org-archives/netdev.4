Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609921;
	b=azZJIgUVjAFanFO353HUZqkP1mlh2CeD4Gn1SKBsfgN5CZBxrk1voAdHqV9VBzExvJ7o
	 bZyrCy9FVHxEzk8RGvhv0tkNK+oNMbXj4ayRkdPrUey3xErlhCAYe0S+7MRom9OwmdLI5
	 ABYHPjb+nKwefhspRyxHBeYEja23eyfsZm7xK8kbR8rh5zxiUajr7wph/ymTqNA0NPEXP
	 6RYkGI4kx8e8emmSbzAOzHORK3qhQ64wt4wHOmZwMMIGnHuvl8Zp/ouw5b3kjdK8/Z4UX
	 kWMXOuk3BAxL/1LhLRardNdNVXRDkLw6afw8lm5R+Lfujsb9SFqWbmGI5KNaOEv371A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EPG2J60tNceRQ0AQUafXNCndMAjKsG7LX2Kg09/oDsg=;
	b=XFad6kyuBQqqWoT2bTnp8JrTobieOEAEd7qg4oAVXmgIboZKDyk5s6tP/H6gA7wa4tln
	 3nTncRXxcyAlWlBPgZCumrlyb7O0JDA4ImuXySU+lJew5VSMj6oB8P196Sbykcm4XoehX
	 4cc1YSCUCKbPCdhaHJo701XfppNz1ALMFaXdQLLWSUWTXzD6hVBQyANPuOc+JmmHR7pK0
	 reSBAitsNqYSss7rNmNNcWYzg5tzUPxkFb3hjWpqknXbDbtymxkH7aKnI8AMpi2hOZqrp
	 nhj2r++UAKzNCzQp/5ajC4J65GpOyDt34GxDpHX/S14vNP6eYnV15rg0VTI+9HsTcCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwhFAn6e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07485606A685
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07485606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwhFAn6e
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55df91cf1e0so11471cf.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:05:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609920; cv=none;
        d=google.com; s=arc-20260327;
        b=a/hYrTTpkEqr9Dg2NCcfG7cdk+nfHR5pZApd3R+81qQ71lcPmJTupV1/Z/QiTJdjIy
         phQL0d1bPx8TghdVENpX8w/UwyHp8T9g5MogKmr+Tes8+x9q5Wrq531uFpyWU189u5A/
         3svpK2fDpypvVYDJqx5VPlQL4OTbLWKBfeSIpuTDiMjNJe4dLx3nWYHAmdDbT0YU1xLb
         AbqPv1bwUzYIPMeNlOWRdp4JrhSwqHsiqSORUJgaP4X0iuCKYYmDqt2UnF2WPM4il8k9
         DEKggVr0ZY6eEkD/07rUjSjDLdU0C6sDzDW1iEmNPdM6imSYziGydM6B3utRYoxGrUA9
         Pe+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EPG2J60tNceRQ0AQUafXNCndMAjKsG7LX2Kg09/oDsg=;
        fh=X2uKcK3/LFaxY/CScosVcGRdkmZliwhN0DSB77IjDjc=;
        b=ZNehYv0zoF2+gHtQlKkwFLnPhnUc1mIUN1E6bzRo2HSXn6Jnc0g3cYJrbtkcHT3DZw
         d1Z6lVahn1m2rOHQUtopiKIODSPNtPFJpRDi1dfebDMSL+l04HzAL2iRjzpjYtdLcaxk
         qsst8quDwfX697BQuE6Gq8IHBbKGg9x8+aBXSyywaIqknm3lszjbySkHaAdY+9SpsW3k
         jb8miiwAlP2hb05n6D82sD0hYd7yi15A+QojMQ2XFXGErOq5vuiNLSr7TR1BsTnLuaJl
         nlBYeuVtdr1vRcSjYQSq1Ak1sqhVPOBjx7l6sf8k4XO2d6c2BhkCUMwImRjVQ3TUDLq/
         4ldA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797609920; x=1798214720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EPG2J60tNceRQ0AQUafXNCndMAjKsG7LX2Kg09/oDsg=;
        b=lwhFAn6eLYnJSDseYbgBqs8rlRR8AK4HJHrpuUt0vSagyz8kliSzWxaoSzUVJXurjh
         ZDfYT0n93xPn/u8/OAxmxSc8fbxsp1uz3i1ypIUFhSKEw5H+dCN/IPiIM6lRCgVVTh1+
         pa6AfXM7JoqrPQa5CkNz9/icW2uVnAHUjY5VETP0whTruKzRra96x66UzsFk5HDS74S8
         PWIBy3dOLZvZSdhJLYHdgM6dBGtaMX3ZdKbylgYCmRjq9w1SIUxxiDv65Bbt+tE2gBgk
         ASYPwcc7XyQiPeHJ3y9Jwo8YoTODC5UVg3v9MmERgrcKSeqlUOu+eX/wrSDBQr2Y7m9m
         +OCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609920; x=1798214720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPG2J60tNceRQ0AQUafXNCndMAjKsG7LX2Kg09/oDsg=;
        b=FFtzMn0N+c/jKoYlh3yHEIFSTIbqBCV0Y/sj2xhPlPSKLlHzb/wl1mu/uNOGVRfxvG
         J9HCI7jAJwjGuT20KvAcYgWmsYBem3Prnq/F265N331Es+CdBsumKuJgN+uOeOgA7+bV
         5+C6O15brdbrz6LV4gGPzGaAvXz6erxeQRn0bFQUbwGvSsALeCuQJ39J9sSOy8kp9NAA
         AUgRDtV93c+jkclI9Xlw00cCWjhBwnkuTubD9DrH6bVmhzWTPSGsm+9gcL1tA3X46F7V
         ypB/wtHzd6u1kLQxa4DQO3bcBKPzWOzReUfW6NWzEvjpW6Bzax2q2eIwk40M9yXY30dZ
         2HZQ==
X-Gm-Message-State: AB4q+uEUbIckldAyPeQkaUa/wivNxRGY4o32CiWnQ3VUmOXWw8Iy8A+a
	fSiLumy0iv1nRUFxnX7PwrgwS8W9/s53FAplSpwI/kxBHxA+8GLqI6jqfwWjoKfpvliuLLpDj09
	7h79gNvLg5kGXYxYdcPw4ccd6QTARtu8FrEXHFpMO
X-Gm-Gg: AZFdTZdaUmD1Ot+ks7UoIuNMCBg0EZoRWJ+rC+pXLuV579FirXQzfl9vrXqdbZSYVLX
	W8kEVl0/PSqXhB6YH1VBXeGxSySbplMvV3yEPYUiIYdQS1VkXhKypdf0fM1q0muttRabcmqPSSX
	vYqu4AgB/XusFxWuK+OP7Yswyug0Tpgrzzf7rdk4dqVCN26bIg7cw3zCD3a71RZL5IcPI6YRYAm
	8UMzN3UPa5wX5Wh/ML4uyLHmGcGpvYikpsZBHuF5bix/R+Vo3YhcsHZMOHRD9K6jm4dmZZIHZDr
	/h3xj6plfCYKYMEPNJj2sSp5yvHuszxmcUtpk4Ak+32jVyV+WczbvsW+lQSGTK6Cf20zsZf4Bi6
	2WSeu4/2RrjFvMlnsrfw3EAHc900xDpCoR2vDsJcnt+ej0wQOCZj3mEC9oZJNRITs0HcFuK7y/L
	J3bx28XKjQhZ2/QbXrfLQeguRv34h5CdJpp2rzrhtGnXxvcjPh
X-Received: by 2002:a05:622a:5814:b0:55e:ac38:d3c with SMTP id
 d75a77b69052e-5605c383ee6mr9875831cf.29.1797609919065; Fri, 18 Dec 2026
 08:05:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev> <20261214062028.1840087-2-xuanqiang.luo@linux.dev>
In-Reply-To: <20261214062028.1840087-2-xuanqiang.luo@linux.dev>
From: Neal Cardwell <ncardwell@google.com>
Date: Fri, 18 Dec 2026 11:05:00 -0500
X-Gm-Features: Aa3M54oNRXnPHm5tUm94ozVBXlS6YvCSaiIOz3prH2YD3gc62du55kFesKTE_U8
Message-ID: <CADVnQy=Rbttcsp+XoQ_yDYCoE6pv+E3zkvCLQ9gHyGPH3=X_+Q@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] selftests: net: packetdrill: add test for
 post-FIN segments
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: netdev@vger.kernel.org, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Eric Dumazet <edumazet@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:21=E2=80=AFAM Xuanqiang Luo <xuanqiang.luo@linux.=
dev> wrote:
>
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>
> Add a packetdrill regression test covering post-FIN segment handling in
> TCP_CLOSE_WAIT, TCP_LAST_ACK, and TCP_CLOSING:
>
> - Overlapping segments with after(end_seq, tp->rcv_nxt), with or without
>   FIN, are ignored without advancing tp->rcv_nxt or SIOCINQ and without
>   sending an RST.
> - Pure retransmitted FINs (seq < tp->rcv_nxt && end_seq =3D=3D tp->rcv_nx=
t)
>   still trigger D-SACK and an immediate ACK.
> - TCP_FIN_WAIT2 with RCV_SHUTDOWN set still accepts an overlapping
>   retransmission carrying the peer's initial FIN.
>
> The test fails without the fix (the post-FIN segments advance tp->rcv_nxt
> and SIOCINQ) and passes with it via ksft_runner.sh across IPv4, IPv6,
> and IPv4-mapped IPv6.
>
> Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> ---
> Changes:
> v2:
>   - Send a second overlapping post-FIN segment in TCP_LAST_ACK so an
>     unfixed kernel advances SIOCINQ past the SOCK_DONE adjustment.
>     (Sashiko)
>   - Clarify the TCP_CLOSE_WAIT comment describing the second segment.
>     (Sashiko)
>
> v1: https://lore.kernel.org/all/20261208085242.826100-2-xuanqiang.luo@lin=
ux.dev/
>
>  .../net/packetdrill/tcp_rcv_post_fin.pkt      | 159 ++++++++++++++++++
>  1 file changed, 159 insertions(+)
>  create mode 100644 tools/testing/selftests/net/packetdrill/tcp_rcv_post_=
fin.pkt
>
> diff --git a/tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt=
 b/tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt
> new file mode 100644
> index 000000000000..1ab9cb426cef
> --- /dev/null
> +++ b/tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt
> @@ -0,0 +1,159 @@
> +// SPDX-License-Identifier: GPL-2.0
> +//
> +// Verify that TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK ignore
> +// overlapping segments extending past tp->rcv_nxt (RFC 9293 section 3.1=
0.7.4),
> +// while pure retransmissions up to tp->rcv_nxt still trigger D-SACK and=
 an
> +// immediate ACK, and TCP_FIN_WAIT2 with RCV_SHUTDOWN still accepts an
> +// overlapping retransmission carrying the peer's initial FIN.
> +
> +`./defaults.sh`
> +
> +// ------------------------------------------------------------------
> +// Test 1: TCP_CLOSE_WAIT and TCP_LAST_ACK
> +// ------------------------------------------------------------------
> +   0 socket(..., SOCK_STREAM, IPPROTO_TCP) =3D 3
> +  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) =3D 0
> +  +0 bind(3, ..., ...) =3D 0
> +  +0 listen(3, 1) =3D 0
> +
> +  +0 < S 0:0(0) win 32792 <mss 1000,sackOK,nop,nop>
> +  +0 > S. 0:0(0) ack 1 <...>
> ++.01 < . 1:1(0) ack 1 win 32792
> +  +0 accept(3, ..., ...) =3D 4
> +
> +// Peer sends 5 bytes + FIN; server enters TCP_CLOSE_WAIT with rcv_nxt =
=3D 7.
> +  +0 < F. 1:6(5) ack 1 win 32792
> +   * > . 1:1(0) ack 7
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE_WAIT, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Overlapping 1-byte payload + FIN (seq =3D rcv_nxt - 1, end_seq =3D rc=
v_nxt + 1)
> +// must be ignored: rcv_nxt and SIOCINQ must not advance. Follow up with=
 a
> +// second segment at seq =3D=3D 7 to exercise repeated post-FIN injectio=
n on an
> +// unfixed kernel (where the first segment advances rcv_nxt to 8) and th=
e
> +// seq >=3D rcv_nxt check on a fixed kernel.
> ++.01 < F. 6:7(1) ack 1 win 32792
> ++.01 < F. 7:8(1) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE_WAIT, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Overlapping multi-byte payload + FIN ending at rcv_nxt + 1 must be ig=
nored.
> ++.01 < F. 2:7(5) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE_WAIT, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Overlapping post-FIN payload without FIN must also be ignored (no RST=
).
> ++.01 < P. 6:8(2) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE_WAIT, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Pure retransmitted FIN (seq < rcv_nxt, end_seq =3D=3D rcv_nxt) must s=
till
> +// trigger D-SACK and an immediate ACK.
> ++.01 < F. 6:6(0) ack 1 win 32792
> +  +0 > . 1:1(0) ack 7 <nop,nop,sack 6:7>
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Drain the 5 bytes and verify clean EOF with SIOCINQ =3D=3D 0.
> +  +0 read(4, ..., 100) =3D 5
> +  +0 ioctl(4, SIOCINQ, [0]) =3D 0
> +  +0 read(4, ..., 100) =3D 0
> +  +0 ioctl(4, SIOCINQ, [0]) =3D 0
> +
> +// Transition to TCP_LAST_ACK and repeat post-FIN checks. After EOF
> +// (copied_seq =3D=3D rcv_nxt =3D=3D 7) with SOCK_DONE set, tcp_inq() su=
btracts 1
> +// when answ > 0, so a single 1-byte advance is masked; send two segment=
s so
> +// an unfixed kernel advances rcv_nxt to 9 and SIOCINQ becomes non-zero.
> +  +0 shutdown(4, SHUT_WR) =3D 0
> +  +0 > F. 1:1(0) ack 7
> +  +0 %{ assert tcpi_state =3D=3D TCP_LAST_ACK, tcpi_state }%
> +
> ++.01 < F. 6:7(1) ack 1 win 32792
> ++.01 < F. 7:8(1) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_LAST_ACK, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [0]) =3D 0
> +
> ++.01 < P. 6:8(2) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_LAST_ACK, tcpi_state }%
> +
> +// Pure retransmitted FIN in TCP_LAST_ACK still gets D-SACK and ACK.
> ++.01 < F. 6:6(0) ack 1 win 32792
> +  +0 > . 2:2(0) ack 7 <nop,nop,sack 6:7>
> +
> +// Final ACK completes TCP_LAST_ACK -> TCP_CLOSE.
> ++.01 < . 7:7(0) ack 2 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE, tcpi_state }%
> +  +0 close(4) =3D 0
> +  +0 close(3) =3D 0
> +
> +// ------------------------------------------------------------------
> +// Test 2: TCP_CLOSING (simultaneous close)
> +// ------------------------------------------------------------------
> +  +0 socket(..., SOCK_STREAM, IPPROTO_TCP) =3D 3
> +  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) =3D 0
> +  +0 bind(3, ..., ...) =3D 0
> +  +0 listen(3, 1) =3D 0
> +
> +  +0 < S 0:0(0) win 32792 <mss 1000,sackOK,nop,nop>
> +  +0 > S. 0:0(0) ack 1 <...>
> ++.01 < . 1:1(0) ack 1 win 32792
> +  +0 accept(3, ..., ...) =3D 4
> +
> +  +0 shutdown(4, SHUT_WR) =3D 0
> +  +0 > F. 1:1(0) ack 1
> +  +0 %{ assert tcpi_state =3D=3D TCP_FIN_WAIT1, tcpi_state }%
> +
> +// Simultaneous FIN from peer transitions server to TCP_CLOSING (rcv_nxt=
 =3D 2).
> ++.01 < F. 1:1(0) ack 1 win 32792
> +  +0 > . 2:2(0) ack 2
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSING, tcpi_state }%
> +
> +// Overlapping post-FIN segments in TCP_CLOSING must be ignored.
> ++.01 < F. 1:2(1) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSING, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [0]) =3D 0
> +
> ++.01 < P. 1:3(2) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSING, tcpi_state }%
> +
> +// Pure retransmitted FIN in TCP_CLOSING still gets D-SACK and ACK.
> ++.01 < F. 1:1(0) ack 1 win 32792
> +  +0 > . 2:2(0) ack 2 <nop,nop,sack 1:2>
> +
> +// Final ACK transitions TCP_CLOSING -> TCP_TIME_WAIT (socket closes).
> ++.01 < . 2:2(0) ack 2 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE, tcpi_state }%
> +  +0 close(4) =3D 0
> +  +0 close(3) =3D 0
> +
> +// ------------------------------------------------------------------
> +// Test 3: TCP_FIN_WAIT2 with RCV_SHUTDOWN still accepts overlapping
> +// retransmission carrying the peer's initial FIN.
> +// ------------------------------------------------------------------
> +  +0 socket(..., SOCK_STREAM, IPPROTO_TCP) =3D 3
> +  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) =3D 0
> +  +0 bind(3, ..., ...) =3D 0
> +  +0 listen(3, 1) =3D 0
> +
> +  +0 < S 0:0(0) win 32792 <mss 1000,sackOK,nop,nop>
> +  +0 > S. 0:0(0) ack 1 <...>
> ++.01 < . 1:1(0) ack 1 win 32792
> +  +0 accept(3, ..., ...) =3D 4
> +
> +  +0 < P. 1:11(10) ack 1 win 32792
> +   * > . 1:1(0) ack 11
> +  +0 read(4, ..., 100) =3D 10
> +
> +  +0 shutdown(4, SHUT_RDWR) =3D 0
> +  +0 > F. 1:1(0) ack 11
> +  +0 %{ assert tcpi_state =3D=3D TCP_FIN_WAIT1, tcpi_state }%
> +
> ++.01 < . 11:11(0) ack 2 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_FIN_WAIT2, tcpi_state }%
> +
> +// Retransmitted last byte + initial FIN (end_seq - fin =3D=3D rcv_nxt) =
must be
> +// accepted without RST and move to TIME_WAIT.
> ++.01 < F. 10:11(1) ack 2 win 32792
> +  +0 > . 2:2(0) ack 12 <nop,nop,sack 10:11>
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE, tcpi_state }%
> +  +0 close(4) =3D 0
> +  +0 close(3) =3D 0
> --
> 2.43.0

Reviewed-by: Neal Cardwell <ncardwell@google.com>

Also looks good to the LLM I asked to review.

Thanks!
neal
