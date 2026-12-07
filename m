Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675981;
	b=BJ+EcteLbGqqhyACXVUWIvijzVGW10lASjklHantd4zukbCSiInhXwr+Acj+6lngpeim
	 O01EoGTSaxkRb1+eJ4mJcI7EbDDT+ltnrBw7Qrz7gkAV5qZORwUkOQIRGfB23PNHjr2fp
	 bnk1mtdh085DjwQ6MgTqK9eASf60CTgLQBKKVkraPOpbQDbYfMu1K3zrHdnKSFKCYjIqE
	 mr252YnIfvPldWDwY/JN3ECU8bNWjtXQVYSFj/sNEK+i9HDHUy73gkxD3C9xvOUlEbY/0
	 ADyMqm8xtlS3j6YOnta6xnyWRGIX6lMZ6+TPu9FuNhUN151ej2wC9tyNxNgBATvXycQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=S7qy5qx1/dkmm3SogY8tSjX/DxBmOXtOx+ZZ1xq0Oa0=;
	b=FLiwxcvCZJFc9QoXL9USuLPd+c+a95cFq8tJ3KMu+RMahJGUR8JIFsLDyBhmFjqWEZiQ
	 AF+MSYy+DdbDP0VDOqjcjJ1fEcrJ5dcQuabs5D9XsVHBoEr6sX1LjTh7ykIc4dvba0TuM
	 pftg1eEg64Z+U86E0KrFWug4hE1YZL0eDv3DYOlyTWShiEGPlP4U4coP1S/eDzcTIOLok
	 cV9kNmfHy5ndCg/oLwqd72a1u2Bbc05GlvJY77mInwBjkdn/aM8SdHsIP9F8hBTn5Hm9R
	 raHeKJhyH3HzQ792BIdT6nnWcuQUJ4BtqewerzGlsGTXGBeFs7tZnwlY85fjHfucTXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCW4eF5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DB7606A6B1
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 20:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCW4eF5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB8001F00936;
	Mon,  7 Dec 2026 20:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675981;
	bh=S7qy5qx1/dkmm3SogY8tSjX/DxBmOXtOx+ZZ1xq0Oa0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=GCW4eF5cjLIu4JTbFWyIWCV6pTFVheEdxWKacMBV1WnmfR5AiiAhh6QLOSrOUmVyB
	 xmpCn77bDxIvzJ1ML1XVA5vaPvmj8jXQOn+5/CWs6xrPAATqLoDpviqagucHJQfeUR
	 IeyMZtjCedYBuBLHyF/vK1JJJmYoqV00tsEa9kFH/5Cs+KMWWuv5sHrhQikX6AgqWi
	 ZxDvyTst1TNhdLz8GIyexYu5A8yRqisfd3k2dJqK6A9u5xrCn0mO4rqwFPlIZjTobm
	 FhOYPCS3/9nbxFB3iWdHXB0nAU0GdxHcf6DhncFD/lht/OjAWhSfq0aML9nyrIqDmN
	 YUCJrXdQRHITQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Joe Damato <joe@dama.to>, Michael Chan <michael.chan@broadcom.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
 pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net] bnxt_en: Fix NIC lockup caused by stale NQ consumer
 index
In-Reply-To: <axcS3PIG2NJuo/8H@devvm20253.cco0.facebook.com>
References: <20261204200334.2294555-1-joe@dama.to>
 <179650142046.3148.16138117899076184982@kernel.org>
 <axb7NUUCq8cjf/BG@devvm20253.cco0.facebook.com>
 <CACKFLi=kCau+yvw9aSoEwyCYbbDG9bgCKSWRnJPSEAujg-ZxHA@mail.gmail.com>
 <axcS3PIG2NJuo/8H@devvm20253.cco0.facebook.com>
Date: Mon, 07 Dec 2026 21:39:38 +0100
Message-ID: <87fqw8x1th.fsf@all.your.base.are.belong.to.us>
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

> On Mon, Dec 07, 2026 at 11:45:43AM -0800, Michael Chan wrote:
>> On Mon, Dec 7, 2026 at 10:30=E2=80=AFAM Joe Damato <joe@dama.to> wrote:
>> >
>> > On Sat, Dec 05, 2026 at 08:10:20PM +0000, netdev-bot+sashiko@kernel.or=
g wrote:
>> > > [Severity: High]
>> > > Does this new branch also run from netpoll? If so, can it leave the =
NQ
>> > > disarmed with nothing left to re-arm it?
>> > >
>> > > poll_one_napi() in net/core/netpoll.c sets NAPI_STATE_NPSVC and calls
>> > > napi->poll(napi, 0) for every NAPI on dev->napi_list. That includes
>> > > idle ones whose NQ is armed in hardware. It never sets
>> > > NAPI_STATE_SCHED, and it does not schedule the NAPI afterwards.
>> > >
>> > > With budget =3D=3D 0, bnxt_poll_p5() never takes the budget exhausti=
on
>> > > break, and __bnxt_poll_work() does not set has_more_work. Suppose an=
 NQE
>> > > is already visible, for example a TX completion for netconsole output
>> > > that landed before the MSI-X fired. Then raw_cons advances, nq_moved
>> > > is true, the loop falls into the !NQ_CMP_VALID() path, and it calls
>> > > napi_complete_done(). That returns false right away because
>> > > NAPIF_STATE_NPSVC is set, with no reschedule and no timer.
>> > >
>> > > The new else branch then writes BNXT_DB_NQ_P5(), i.e. DBR_TYPE_NQ.
>> > > bnxt_disable_int() and bnxt_queue_stop() use the same doorbell, thro=
ugh
>> > > bnxt_db_nq(), to mask the NQ on P5 chips.
>> > >
>> > > When poll_one_napi() clears NPSVC and returns, the NAPI is not
>> > > scheduled, no deferral timer is pending, and the NQ is no longer
>> > > armed. RX, TX completions and, on ring 0, HWRM async events on that =
NQ
>> > > would then stall until the TX watchdog resets the device.
>> > >
>> > > Before this patch nothing was written on this path, so an armed NQ
>> > > stayed armed. The comment above the write also assumes the NAPI stays
>> > > scheduled, which is not true for netpoll.
>> > >
>> > > The legacy bnxt_poll() handles this case explicitly: it re-arms with
>> > > BNXT_DB_CQ_ARM() when budget is 0. Should bnxt_poll_p5() do something
>> > > similar? For example, it could issue BNXT_DB_NQ_ARM_P5() when budget=
 is
>> > > 0. Or it could avoid calling napi_complete_done() for budget =3D=3D 0
>> > > altogether, as Documentation/networking/napi.rst asks.
>> >
>> > I think the above might apply for Bj=C3=B6rn's patch which was just ap=
plied [1],
>> > but I could be wrong (added Bj=C3=B6rn to the CC list just incase).
>> >
>> > Maybe Broadcom can help: does a P5 DBR_TYPE_NQ write cancel an interru=
pt
>> > that's pending but not yet sent?
>>=20
>> Yes, I think Sashiko is right.  BNXT_DB_NQ_P5() will disable the NQ
>> interrupt.  So netpoll can leave interrupts disabled forever.
>
> Thanks for checking.
>
> Maybe something like this might work? If you think so, too, I'll send a p=
atch
> to net as a fixes for Bj=C3=B6rn's patch.
>
> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethe=
rnet/broadcom/bnxt/bnxt.c
> index 9f8ceca047f7..9f16d71caad1 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -3427,7 +3427,10 @@ static int bnxt_poll_p5(struct napi_struct *napi, =
int budget)
>  				cpr->cp_raw_cons =3D raw_cons;
>  				BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
>  			}
> -			if (napi_complete_done(napi, work_done))
> +			if (!budget || napi_complete_done(napi, work_done))
>  				BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
>  						  cpr->cp_raw_cons);
>  			goto poll_done;

Ya, this seems like the right follow-up to my patch. Joe, if you submit
this as a patch proper, feel free to add:

Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

to it.


Cheers,
Bj=C3=B6rn
