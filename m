Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675896;
	b=V4HBan7JTA4vuazboiQtIEsLs8sPbNmgcx69DAFAretC6jSLAIvdYb234Rqc62La2C0G
	 Wkxfyl8SDLkwNAaSN2vO1oD5115+tb1mkz/TxcX4KaAr6kmuko0954DDCVQ8FP/kbTvq/
	 oFI9UV2mFObwNVc6MvQcUN2o9srgyT2XY1NM+oEg5vvrA45p557ke52bmaQEHVPlTMt6J
	 FXJnsyCQFdmBets893o7waf+BVnWDe2zNbvnzdAkBq26my1pEYND1yM7sR15F7osv5OcT
	 hz3WAU5kdHlWVpJe/pGrvykn5zwm+VGo9CBYNS197IIM7j63fhNmkSv2nRcwr5rf68g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xeE8mLx3uMrhn1iFFA3iGiPJQC3WOE29EoyffQI33pk=;
	b=vkCsDBdpTSaBNQ2vsBitsO6Tw4RaGTM84snEQncQJZHEWpLgwAgsYKz0xiW/ii88ME9f
	 uaxyzPUsHy9V/X6mtjs+jBoGOdQVn14LEV9+IX9F5ufSTWXlluJj4k0yyglAbiJH1Mp+r
	 /pORtY8d4S6E0YW/mR1cRrtsLRNaPJc52/DH0Br7Y780NzzH25vtLuQceoE8r8wpLlp9m
	 q0qwE0I42aU7jWv8FVJAIVTdqi8ktRt+BUkhOWcMnArs8uqTB5XaUNeVZVYnsUV9RnhFt
	 3iUvqfJnw/mwjBw8W6w2A19zBDb5Y47E0q1eyp2g0RAjmZAs2KTx4OAxlqeCIxPmXxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAKy5Z0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DB7606A330
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 20:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAKy5Z0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DD221F00A06;
	Mon,  7 Dec 2026 20:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675895;
	bh=xeE8mLx3uMrhn1iFFA3iGiPJQC3WOE29EoyffQI33pk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=SAKy5Z0ejXthBSt+vZy3Yp5YnOfGkyt0y5YP07Hfpy06YzkZfZHL56wqu+j4QzyRV
	 J4NZfFNWUbNuZZWHfEUR2t290itWAphhRra5ChdiTQlS7FR73xtnH9WRvywZiPh2T2
	 GFpc/7QFZLe8f0gDyO54yIcSVh1wEqUCXctnLTF/qsMdZhmLM3TY8dvSNplMBvJ7G/
	 BMvTvyWKqZZSYwQronpXXsJwRgXExCeJxglzUk0nV+CqrwqmiFH3j/skYpO1CZZuo+
	 LsDiUhVryfNenpAZa+1VCDJoczcihQfHFAceim6NeMu5MWaZAek+QQ+XaqC3Ao+32a
	 yKMIy1gzVlW3g==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Joe Damato <joe@dama.to>
Cc: Michael Chan <michael.chan@broadcom.com>, Pavan Chebbi
 <pavan.chebbi@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] bnxt_en: Acknowledge the NQ before completing NAPI
In-Reply-To: <axcBb2OsjXP8GBym@devvm20253.cco0.facebook.com>
References: <20261203112343.3524699-1-bjorn@kernel.org>
 <axcBb2OsjXP8GBym@devvm20253.cco0.facebook.com>
Date: Mon, 07 Dec 2026 21:38:12 +0100
Message-ID: <87mrqgx1vv.fsf@all.your.base.are.belong.to.us>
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

Joe Damato <joe@dama.to> writes:

> On Thu, Dec 03, 2026 at 12:23:39PM +0100, Bj=C3=B6rn T=C3=B6pel wrote:
>> On P5 and newer chips, NAPI tells the device how far it read the NQ
>> with a doorbell. Currently, a poll that finds the NQ empty does so
>> only with the IRQ re-arm, after napi_complete_done() returns true. It
>> returns false while busy polling or deferring IRQs, so a NAPI that
>> completes without re-arming never frees the notifications it reads.
>> Once the NQ is full, the device stops notifying of RX and TX
>> completions. TX times out, the reset fails to free and allocate rings,
>> and the device stays down.
>>=20
>> Acknowledge what was read before completing NAPI, while the poll still
>> owns it. In IRQ mode the re-arm follows with the same index.
>>=20
>> Found from the console logs of a BCM57504 in real use. Normal traffic
>> with deferred IRQs, e.g napi_defer_hard_irqs 100, gro_flush_timeout
>> 200000, lost the device in 19 seconds at 0.1 Mpps of 1500B UDP to one
>> queue. Also seen on the WIP AF_XDP series running preferred busy
>> polling. Both pass with this patch.
>>=20
>> Fixes: 0fcec9854ab4 ("bnxt_en: Add new NAPI poll function for 57500 chip=
s.")
>> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
>> ---
>>  drivers/net/ethernet/broadcom/bnxt/bnxt.c | 9 ++++++++-
>>  1 file changed, 8 insertions(+), 1 deletion(-)
>>=20
>> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/eth=
ernet/broadcom/bnxt/bnxt.c
>> index 85ce4b2e297e..9f8ceca047f7 100644
>> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
>> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
>> @@ -3419,7 +3419,14 @@ static int bnxt_poll_p5(struct napi_struct *napi,=
 int budget)
>>=20=20
>>  			__bnxt_poll_cqs_done(bp, bnapi, DBR_TYPE_CQ_ARMALL,
>>  					     budget);
>> -			cpr->cp_raw_cons =3D raw_cons;
>> +			/* Busy polling and deferred IRQs keep the NQ disarmed.
>> +			 * Free what was read while the NAPI is still ours, or
>> +			 * the NQ fills up and the device stops notifying.
>> +			 */
>> +			if (raw_cons !=3D cpr->cp_raw_cons) {
>> +				cpr->cp_raw_cons =3D raw_cons;
>> +				BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
>> +			}
>>  			if (napi_complete_done(napi, work_done))
>>  				BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
>>  						  cpr->cp_raw_cons);
>
> Sorry, missed this patch which solves the same issue I am trying to solve=
. I
> said I was going to CC you on the other thread, but I forgot to (sorry).
>
> Incase you wanna check out Sashiko's output for my patch (esp the high re=
port)
> check [1]. Not sure if it applies to your patch, but I'm gonna try to tes=
t it
> later today if I get time.

Thanks for pulling me in Joe!

FWIW, only the 'High' finding applies to my patch. I'll continue in your
other thread.


Bj=C3=B6rn
