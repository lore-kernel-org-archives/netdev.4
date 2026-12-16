Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797421846;
	b=Kf1lfo1+lVGNMhFiZQSJxLCGPAGgg0hhJ+RMEF7jW2o5kCyC5vyLeOiOvaBTfgeCiH3Q
	 u9NRKO7es5RUW0kCLgydD5Lowt7zKZG9x69FaDlpaPYH7n8hV6qwEFIfptYIaZsWT1cir
	 v9f64EEXm7Xsgat80Ij99//vyPJuIdcUrNuUmk2dC0vQkw6/QKhSeasx365DrROtSlBfZ
	 +AYHBALsR71Ot2SwA3pTYrSxkIJLoUMnJcvHNs4XC71DRkeuauB+Jn0qLqV492qTCc/C8
	 Neo+fc2yDCPMsGShyemdFmOB3QDcUUx4RdhbKCwOsoN2yO8xcSVqGpFi42632C0637A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+qok24TJgN52heYoXURDacFPwWl8arnt1xCc433stjo=;
	b=JNWXrCvc+vFswX8MQb43WNmVOJso5Mr1+hDTY1Ic0P3Md+PWGvtjObOa979XdM7W2iIi
	 KbXLFZ7SQVq2hGkb8JQjSoQ8OzOa3YZpqT/FBuF+wAC484VRIWuofhGx6YqaHMxC5zazd
	 GU5PjC14MIfB5ihfItrpp/efJltMQEGzyzak3cdGIRActNY9Yp6xsNgouclQpdfowZzw3
	 3o81F4kMgORYQintiBRjHAcAVnRW/3Cr0YftOJpnvMmjJZfoKjKZBo3VLcL2M7Xro7TnL
	 cpadL8sOZZXYwdqH7n60pDjW1fwdAaf1/z6WgALe376jT0C4/A0NNUAKvV4kjMk1x8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58898606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58898606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f156ce1844so54182b3a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:50:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797421842; cv=none;
        d=google.com; s=arc-20260327;
        b=X9psfLeA20I+I73mMYcW7/w0ky+y/5AMBQn0rGjXRSwt0CaFxr7gkrrYd2a4UbNbew
         lC6UZbcelZb6Fq2mDEqe6KBc/xZG1HU+CpYVr445rbW1JGexUSbxCAqvRH+KjXp7Nw8V
         qFhaaUvk6jJjoUnUbJuCgQTmBh0aPGy6u9RxZZTXUEkWTfPUXB1s/SxOn8aB9Vm087Ej
         X75MBAZTZMfUs4b/bw0eZ1AXWOa9NdkgMHOfHE0yIhcTRb4cETAFHQJKJX6N6e3QfVCC
         SvE4fLaAtWbcTDEEWoGw1N8DqrNT9le820ren1SuGsOx/yxdbRA1HzKKcN5ND/bdTCyC
         Gqbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+qok24TJgN52heYoXURDacFPwWl8arnt1xCc433stjo=;
        fh=g04hWRia5zjZKDf9pi8C6QFBAKlqqVYCGv2WBKaCLoE=;
        b=YbwZEUMmm3JXJ/f5s42hzuvmD1Jcq5zHbIXAM9mcLtXdbsmU8PMfzd2G0LRf/hdA8q
         jq3CAeGjPXbyRzcuTxFrFjqkgFvTnp8HnjiJi8OfQgleO0nMIh31Xe4ejlwfLvMxLpbk
         GD11faMNM9B1jRSHud+mTFXCS8SVbDuojWWtx1IbDuE51LbcXuIMp/eFHuE69LeMDRIt
         +zpqSOHmesUHVqoLDdteUlissDmmUWxrySovaHTnvYkCzDAu45428MSYI8s9nSQcU/Hv
         Z7aDf/84tVTZDD3/JqbsJoaaqL2DFL2C9BBSl8+8PhFiFusn0qnsPLtE8lBESJuoxpGv
         smLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797421842; x=1798026642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qok24TJgN52heYoXURDacFPwWl8arnt1xCc433stjo=;
        b=WSi0u+CUuv1aoAP4rpof1jSjoRyPzrQbe1JQzYQq1eoocO+zOD/IIRVEAl+jWHsYTp
         CO/4FhH8wQ1PbYvZMe9pbML/hoJcrXKOEAgudIBUSB5L5zdhFkmpTQGXfk3tqNhq8zA3
         RYAplpUCazG3T3/5K1yptRxHUKU9cR4kyi95Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421842; x=1798026642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qok24TJgN52heYoXURDacFPwWl8arnt1xCc433stjo=;
        b=N1twijpJp5WyDsLLnyUEeH2N+0uPGkKHxt6wDu5uGKbYfrzLC/HP2vdSiXQLUIFxp0
         MJPY4Hc9HzJNlcnf4nFGZlGQu5IBv/RawS/r2myS16A3SdjSSg4Kr2xsPcfMYdXDT/kn
         32ovs5ma0BLkPavXL10i65MhmiaRFScTSJ0Q4dPEWZOg4qYyqRvV/KQKCYFN1hAQW2I6
         R5TlWNijuSZXqutckNWugJ6YZ07VtgK+cYwrX2OvXxmuR7h4qj+DToZKKzMy6JNWhADz
         e+9tsv3clKADEtLUZPYLdxXGgEDE0R9SdT95RCCZuqD1HsZZMCIOxeMdY3T2VMK4RYE/
         ur7Q==
X-Gm-Message-State: AB4q+uGwdSQFKE4/AMGqPt32W/5CCQkTcNF7DxexcfEoJVMI12fVsKT2
	4z1Ncu1zarukD4E52A+tuivaxqvWomMxgUMo8wX273TsB8M3iQylBVWCN3w9A2zbTSofzgE0gDz
	fMn7X3sKst/gXMpjWnEz7PwaH/wWQqitGcbHA6R31
X-Gm-Gg: AZFdTZfIz6FkBXg6b6gePVKc/kwEYd59wmeEI+vqpgEppbGZI+OkxSE7RQLNael/12K
	DNvVL3pt/inraRIBgpyamzFVKKRwgLrAbOC54+1akCyCcv/upL5An+Q426Zwu+ow+9LUHQNLCPG
	9NbkaGZ27MO2IAsZbO2uDhuVCpIYYtEBWrjMXMTV1Dld18ehlnRU5KZyfZUpVCLNtRIEdE6XDgZ
	nC+0kJwlr4GQb7+u1nBR8nQasO8zzKXwQSVn0KHHBrzLtEEDs8NEYFG+yrdg8BULOb1lCq4tyxC
	D8pzSAy0qCE9CEvIEBvr4ynRjUvCNrxo8dEXJqTxs2aE6+6MwNWjT+89QU86W05Oyf/z62g/w/w
	PQDkI5DiFO/nWfEOjQzHrKUgIEeK/YF9AaCUqo7SaSnAdcfIzXOg46OnYYehiQ8nsy5NQHZp05v
	/YLCRUDjXHapDf4YfX/YfQ4KBNbuJwsQ9PhhicrzyUCBW8f6DzD9H96FkJ/amdWMubdMnKFkE/i
	Ps/kuuk9iUNaecjsQGP6y8odgMsdB4AuRx6ANzC1IXaWTm8iQ==
X-Received: by 2002:a05:6a00:23c5:b0:874:705d:f659 with SMTP id
 d2e1a72fcca58-8f08d3de904mr2115052b3a.39.1797421841571; Wed, 16 Dec 2026
 03:50:41 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CORE-YCVG.v3.r0.20261207115554-1@mojatatu.com>
 <axlJ8smRlaihn7Wt@chamomile> <CAM0EoMnWynN8pjgOnmOrhJ--D=KepfwcEWT0ct2ZQ=2Tiby-NA@mail.gmail.com>
 <axmTb_-0LB2rWk7M@chamomile>
In-Reply-To: <axmTb_-0LB2rWk7M@chamomile>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Wed, 16 Dec 2026 06:50:29 -0500
X-Gm-Features: Aa3M54oSTyU12M6TXp0pGFgmAuxg8wwyhQc0AtqQxfKutkgiTAoK4zkYi3SZCT8
Message-ID: <CAM0EoM=T+7uRV6Mz466VbbXFvwZxJcdueEVrSDjHYi77GPz7WA@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: cls_api: unwind a failed indirect bind
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Eli Cohen <elic@nvidia.com>, 
	Jiri Pirko <jiri@resnulli.us>, Victor Nogueira <victor@mojatatu.com>, 
	Qihang <q.h.hack.winter@gmail.com>, sashiko-bot@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:44=E2=80=AFPM Pablo Neira Ayuso <pablo@netfilter.=
org> wrote:
>
> Hi Jamal,
>
> On Wed, Dec 09, 2026 at 09:33:45AM -0500, Jamal Hadi Salim wrote:
> > Hi Pablo,
> >
> > On Wed, Dec 9, 2026 at 7:30=E2=80=AFAM Pablo Neira Ayuso <pablo@netfilt=
er.org> wrote:
> > >
> > > Hi Jamal,
> > >
> > > On Wed, Dec 09, 2026 at 02:33:36AM -0500, Jamal Hadi Salim wrote:
> > > > This is a followup of commit 1fac52da5942c ("net: flow_offload:
> > > > consolidate indirect flow_block infrastructure") as reported by Sas=
hiko.
> > > >
> > > > The issue:
> > > > When an indirect bind fails, tcf_block_bind()'s err_unroll frees th=
e
> > > > callbacks that the indirect provider created. flow_indr_block_cb_al=
loc()
> > > > had linked each callback on flow_block_indr_list, but err_unroll le=
aves
> > > > that link in place, so the next flow_indr_dev_unregister() walks th=
e list
> > > > and reads freed memory; the cleanup it then runs touches the same f=
reed
> > > > node.
> > >
> > > It looks like a notifier to drivers is missing, so they can clean up
> > > what they have internally allocated and registered on this error path=
.
> > >
> > > Would it be possible to follow that path instead?
> > >
> >
> > The driver is already asked to clean up on that path: the failed bind
> > frees each callback, dropping its per-bind state. The only thing left
> > over is the core's own entry on the indirect list i.e following the
> > unbind notifier wouldn't reach those callbacks. On a failed bind they
> > never made it into the block's callback list, so the providers would
> > just report they can't find them, and the unbind would then ask for
> > filters that were never added. That's why I kept the unlink in the
> > core for this fix. I can implement the provider-notified side as a
> > separate net-next cleanup.
>
> Please, let me take a look and see if I can provide anything else,
> give me a few days, otherwise we can proceed with your patch.
>

Pablo, Sashiko pointed out some issues. Can I post a v4 while you
continue to think about it?

cheers,
jamal
> Thanks jamal
