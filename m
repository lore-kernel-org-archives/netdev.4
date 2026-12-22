Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941333;
	b=lz7ZhCs5G40HMorMZZqQmvB8gIcg39OcUz7LvPRECFynVMNUHtx7Bh2ytChhpIlpSiZY
	 ScfqQbiwc7y+d6AU1quOPmNXhit22FnGhDR4kJOnJFEoZDQnl6VVGFx8WH07MrmzoUPpW
	 MKCVAPQT4IQTfh93CMK8v8c7MMgq3QbZxUdc/q2iiAagIuSvwEAlT7XUxEDAofdXOj1dF
	 ZjtCmp5M9HCp4KEek7QCZIEZux8wJB7exQwyMNHeFfhtfvaeVBc6mZAI2Jj+UVqE6gvwe
	 S4MLeNSQV1iCtULlh6XW7QFGziE5XHIug24/89Gxes9rOwWqOPDlCjs8ahZ8m5SMCiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941333;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=qzujNYir1dSXXV2uEjKYMzRDFnIsH7ASNulJ+fy+3I4=;
	b=fP4JsNlwTlbuANaSKyyU/Q4oWST9iOklCqPCPKDCJ2kYGGpFLgYCW1AmVrye0SwyQUXf
	 C0L0biG+PEqKPrginfInIPItUKE160oLyFqz1VXlpM+mOegw2bPI5SM2gnPpoeVAd0+Vk
	 OrBvlH0NZ0Bne2SxNPUpcCEx5kCISU0rZ1GZ3LoCwzEUuLPKGzFYpAqGwmUQv1Xr3QS3+
	 AaX2nGj78emxTvTjk+DWp5Z0g93VqAhbs6y3IlRZISUm1fTEE9wzxfpgUttNqQgVjLjL5
	 exWHlQkGmyxYWfy2/PutY8JspVNuPSzL3SCm2oL8IGZszOCtArUmWL3sLbJK+UkdGtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=t.fuechsel@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=JQIeBwK4;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB93606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=t.fuechsel@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=JQIeBwK4
DKIM2-Signature:  i=1; m=1; t=1797941330;
 mf=PHQuZnVlY2hzZWxAZ214LmRlPg==;
 rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:lLO9U1RCxWcnFU0+APRt/aGJzBrl
   OcoSWN3bcJpCoHgL9lSpeQmVCNt9D1Kh83w8l7pJVu9aGYfQI+tGTY+Bm6PIP1erV2Z5i3kCNe7
   /evT2ASQvRQEjGT8phGZJc2w1LajcbDWTZQug3WAIyMgzWKakuupg9WQw3L5EoBGtEMlWptXLBx
   u0OVdKRrrAYvSz92QdQ6+6JxD8+L9Zz0FYWa28wBotKuRftL97anep5MtlMt0IsAs8dGyWEOSNx
   8aGr0XoD94nrU92MZL7qgOHcKKWiy3/1Q2Bwg38jSe9VHEbkn/n9VTLDEOelmWt8/9eeLeBTSJ4
   fPvHb3tNxQYUvA==;
Message-Instance:  m=1;
 h=sha256:
   R2KlkC2q1YzWknR/orapXY81K8nP7UIrjrsFvY0zSeM=:
   gb2e3MpXD7EagKahwyoLTDDKCvrSn1qdvtPtyOxkHos=,
  sha512:
   4WFRmlFQzKLZrqU72AwtMMKgStggdGLtEzovPZ5nUV+umMLN0YIX+6JNpvMJLghXpqgh+PSmUiVXEBBH+mct4g==:
   iOufv9Uh77U5wiUQxJKeIQ391hXnOsCdHjaZ0AwASvd56iNt7MhZbMA8BHLvC6nib78/dkD60IUD4y5EsSvGkQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797941325; x=1798546125; i=t.fuechsel@gmx.de;
	bh=qzujNYir1dSXXV2uEjKYMzRDFnIsH7ASNulJ+fy+3I4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=JQIeBwK4bsQTphemSQlJ75g6j+nYJMUpPewmF/9/Iz7CYZeaQ8On2gojZSpILC8Y
	 052lUbTdAzE2HYV1eHRkh6IbH7f78XlglZ450BNIXRA9fYem1axTqRuqMpJSGQ6DQ
	 fHr0ZUIdQeEcg3x+BXLujRxUMxS7A2CoYmI03/3VvNfjiYQqssOhfoKQkWO3gh44a
	 a5+6u59BupOxVQSraUEX6jVMHeLavLx4c7QVTBCxX9y0A0wdkqby6FmaSLEpbM0ol
	 qdnl9vPNMBJpen+HoYr75NP3SYxKiZAo8PO1O3KP34HRc+VeV3aD5O6VjqOukUSy8
	 gxlhCzR8orb2X0ftcw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N6bfq-1yQm4h128E-00xsYH; Tue, 22
 Dec 2026 13:08:45 +0100
Message-ID: <34448708-ce60-42e9-adea-7cc957482196@gmx.de>
Date: Tue, 22 Dec 2026 13:08:35 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] tcp: roccet: do not grow cwnd when entering RTT probe
To: Minghui Zhang <zhangminghui01@kylinos.cn>, netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, "David S. Miller"
 <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>,
 Lukas Prause <lukas.prause@ikt.uni-hannover.de>
References: <20261217093819.667451-1-zhangminghui01@kylinos.cn>
Content-Language: en-US, de-DE
From: =?UTF-8?Q?Tim_F=C3=BCchsel?= <t.fuechsel@gmx.de>
In-Reply-To: <20261217093819.667451-1-zhangminghui01@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:6DE0gtnxXtn/83q8wewAySkr3t9ILGOw00LMmeLzFy8G139Bhpl
 U/m/1ibiJVfLtXXW5uwkD/8X+Zbcsaol6OYLWp79Mk0fA4IqOm0lEmdpVhvW+Pn/gEpdbnY
 s5ZT4uNR0decfEMb2+NGU2M1Eq2sTNsgdkswCV8+R6eu914qbawYlYNebUySreBTPsinnBC
 L1IS6wsPZSbGShczsbjdQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:YJKH4MWVcVM=;Q62pqoSCXX8cE9lpSBQ7tiNInHy
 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
 Ovw5c/jPcx9dKmU23DiPDjsZ7uqGFgLA9yl0g==


> roccet_enter_min_rtt_probe() sets probe_cwnd to max(cwnd / 2,
> TCP_INIT_CWND) or max(cwnd / 3, TCP_INIT_CWND). cwnd can drop below
> TCP_INIT_CWND after loss or ECN. Then the probe raises cwnd to 10.
> For example, cwnd =3D 5 becomes 10, so the probe sends more than
> before. With the larger window, the new min RTT can be larger and
> srRTT smaller.
>=20
> Cap probe_cwnd at the current cwnd, so the probe never grows cwnd.
> The TCP_INIT_CWND floor still applies when cwnd >=3D TCP_INIT_CWND.
>=20
> Fixes: 819d59638796 ("tcp: Add TCP ROCCET congestion control module.")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/all/179179785248.434549.168298376493513827=
48@kernel.org/
> Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
> ---
>   net/ipv4/tcp_roccet.c | 2 ++
>   1 file changed, 2 insertions(+)
>=20
> diff --git a/net/ipv4/tcp_roccet.c b/net/ipv4/tcp_roccet.c
> index 23230e315bbc..fea670908986 100644
> --- a/net/ipv4/tcp_roccet.c
> +++ b/net/ipv4/tcp_roccet.c
> @@ -559,6 +559,8 @@ static void roccet_enter_min_rtt_probe(struct sock *=
sk, u32 now)
>   	else
>   		probe_cwnd =3D max(tcp_snd_cwnd(tp) / 2, TCP_INIT_CWND);
>  =20
> +	probe_cwnd =3D min(probe_cwnd, tcp_snd_cwnd(tp));
> +
>   	ca->probe_min_rtt_until =3D now + interval;
>   	ca->cwnd_before_min_rtt_probe =3D tcp_snd_cwnd(tp);
>  =20

Acked-by: Tim F=C3=BCchsel <t.fuechsel@gmx.de>
