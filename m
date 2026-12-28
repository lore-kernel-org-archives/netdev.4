Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798442280;
	b=ES7wPjsIhFyDCzIUiH9YzEu24+d7G+zmDyZIYYfGOgaIiMFfYtb6oPEA68BmHF5cWIzS
	 yLT1WWmmA5uEms+DVCFVGvWeGcXhmBuKE7eapsItIt8wTE7P3HIzegXTRf//I3h5BBsXj
	 bra+F9FzAOqY6i8RhybCfajl6Zz3/OeV2a82mc5PlZUHf5B+PKsE4blqEtQivH1tJJ8ZT
	 4izMyVWEv3AjoQIuCQNdwX7UaV3Zh1yZE0fYjrCptZlyqD0aXQ20uaMiW1N2ChNKhV7Au
	 gQzO8/xawXxKgMh18HJhLqfXp8IRaink/nhJ9yazdyVbGJmef+0Dj9GJhRdDWS5JseA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=dTz1F9hbx6lJYpp1WfHc62QAU+oAjWHhNUbyokEF1e8=;
	b=FzVcium2iO1CA3rQNtaHyOPC1ER4SN4Q3saurdVwSdoEhEiISmVlcMrazZeJ6QSh0GBT
	 zmOkvqBwIqEAsRLXr3KB0ortxQZZVNZKJRe6b7Yp9zFM0Rxpy28F8l3XpWIIWs8whGOs+
	 Glko6n55pMenx1lGZxHfxCu4b2CsgrDEVaP87OyPVc3M3bgaZi9ZqAx+ZfJqUJIpjZPyH
	 QAgX0Dil+7en6GpXJ2tvAVLs4YKEEtNqXbVMdoNpEg8wZ1fGNhnYSXqLFajQ9hqkg3A5m
	 meoyXemNpL5kRRITQxlE1eLLzVvN/F24xrYSd3F0p8HitAH2bfdxO2f68O1FEP5xOBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehnYBvZR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C36606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehnYBvZR
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8f0a24ec2so49272437b3.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:18:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798442279; cv=none;
        d=google.com; s=arc-20260327;
        b=DINR/6g8tse/MZpVXlrhF8NDC4SfT5g7Xg2ZQbjxQ6Q+EMMsz7CmfBPfe70rWMDw+v
         7ILWhO5Yf0PlT6Jj3deKybawprB6dTVPvajws/D//T0JrV1R/w9kfNCGAyHC03saPIDj
         4Qdq3BdtM/rAkxuZjHuq8qkO1oZiZs3lRlkfwF8aAOSNYj1mPr/8P6UJh70PhtSwSk+f
         oQ6MIOmbh0TGQF77ys70X5TfZ8p9XPmaynk3KtQZfkqzNkr9Hspw9xq8grQdjHb/R6RJ
         s/3Ul8gEiqXnJwhsaKcdILPzDIVZDXsIxxAbAvrznl+EaJmxGFT482LChm23WB46xwhC
         astA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=dTz1F9hbx6lJYpp1WfHc62QAU+oAjWHhNUbyokEF1e8=;
        fh=DhgQK5sO+T5s/tNF8jmBBNHy/KENhFv60rYc5OvLL5Q=;
        b=AaIiwmTU5SPFmslfGu+2ndbXF8sy9qCiJmmKa6sts/plfDY59rEJT7gMXxxmyzYMlH
         WjQSxccZWfcsxwk+DEr6KNyy77jNgmVCj/npiy8ruz2ivGuRXJ9XxR9L6TY4Gzcy1JGh
         DFbKbw9PjdCM/DlJt4C67FANa2kx4XvXonx0+H9L0pnDeuhp7OMkr81cm+oBzhCYu24i
         10koj5nkagxl5lsp1qCBjUSMRfKMl+m6B/YXr96/6aV6pzYrKtDdnysbGi9vCX/dy+tu
         U6ZevqYVsEBcSgj06VfEGrIJCapa2rOJFuOKWqHdvMxXypDXw1pNXU1VKZuPoWyWMryp
         aoHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442279; x=1799047079; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dTz1F9hbx6lJYpp1WfHc62QAU+oAjWHhNUbyokEF1e8=;
        b=ehnYBvZRfsVt27z0ZywFx1/6cQs4eTxTM8lFcYIEJw5EcxyV//Pd4rnOeoYFyvMUWi
         bkxzTlw8h64WvmaxzkXc+PDDIHRWbY2Nzq/IF2l0wsVku1YgMSwNIsyf//3u2fdC9haP
         hKPC6O/ugNfV2A9/y2nzqsDA2ItWJKHPaujc7+UPbqFEqCipDOdqGpyrgtWZjqA3Tn8X
         UOB9+NhGVDj2qjWDfjWA9TMaEiTY6b4OarCchSSqytRSKkxlUKKp2rilJol7lx/Jl2BE
         ynNUQomfYWZ4Je6zSkhCgbzZ6tqcWPx6p4KCGdPjYHZCMelvDCegH8qpwloCenzjtPBY
         eDjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442279; x=1799047079;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dTz1F9hbx6lJYpp1WfHc62QAU+oAjWHhNUbyokEF1e8=;
        b=EtcieArPCDAX5NZXsmEvTCfkFI6EuoIwdJP6DHtSuV9LrlywKTh/7zsM/SefOCQ8KA
         VoElGNVzSLTDTCeCfwe03MRMsS21k0arHgg0Uq0nT9H0HdJhxfAlr4je4oLEpn9HCH6K
         Yge1aI24mzESrrGS57bPPJ7sp9Lcre6b6zkfGLpJ2t8WU83E2nLmX/4Eg92fEiV73FLg
         L0i8nrMr0GleP4Rh6i84Ic4zq7KBVm0Cn2pmmWZ/QDrejaOrCm0cD9qkX7apg66Nj7Fy
         MOc+q0K4EuLdzhaYVkJ7gVA/hEMEVVSWKOCMbySfDCBghtAP8448DmYG9UPBR5mROVsE
         dlAg==
X-Gm-Message-State: AB4q+uHhm7rN41yLRSBN0H3keIsSZ8bfNAYgF1FYOuqoaIoEiswznhPD
	kvg5XL++vHfi4ryBLRC87w97XXuJhgc+nWit5UJ0nR/eXC8kcPVX2PDvfMgD/6nOk7sYNNYtYsj
	d7ThwJ8WiKcv7BoZ5+d6lEvBXijlJeO9yrwQBKG8udRe5
X-Gm-Gg: AZFdTZdSnKEsF1N+VMg4SlHnWvL/S/PFV4CiHE2fMYcalwGn7PTUIZoHBmgsYt86+C4
	ZDDfzJVMAM+63NB0f8qsSix695/ZOs2KXJYylO0CbqWZDpMh4/9hHIMv4rIQfiKuSfkwEB94QpP
	lq2pxBh0+g3+pkL3yeYoyS94cIn80ezF75FriIXp6CvqLbHz3P6TdgY9+7MoZ4LC8qgPATdOPYP
	IVEI9ABkto68/ZDlcHOGGd5bWUHao1g4U3XRA0HoeZjIr6wwUA5LPfByV2GJSbmga3oTXF0z17W
	dBRJTHJ9gQzZ0x0zwPcTaVIvLCUaXZvLgBr1nydSkt3mBzPTQNGU0RIYCYZPe6d3OsUVwpyHZcL
	QRmNrY81EYlCQLq2041d0MHSv357tw4B27O6ANKPy74q6qcmeuPiREHW8QDclK64mtsqbUq8mor
	xV4SuTBG9rxGmEduwPOPIDDEUo+oc51KFZGDFcg1FzUf5qRuKjgIQU786FX8EXzlct9Lmt3nsXu
	RDM3L10GZO1f34z6whVBzh/Hy2L/iiXc/Y0
X-Received: by 2002:a05:690e:1349:b0:67d:e9c9:8e1f with SMTP id
 956f58d0204a3-6820ebc1834mr4927670d50.96.1798442279140; Sun, 27 Dec 2026
 23:17:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayx9Xleg8a1r-CaI@fedora> <20261224065001.652-1-goodmandqp@gmail.com>
 <ayzgm8O3v1Dr4KZn@fedora> <CABgadCsBr0j7agu0NhYUuxBubp2uioK9xDffN-goWhhqSPLJuQ@mail.gmail.com>
 <azG1oSQahBmPV0GE@fedora>
In-Reply-To: <azG1oSQahBmPV0GE@fedora>
From: qipeng ding <goodmandqp@gmail.com>
Date: Mon, 28 Dec 2026 15:17:48 +0800
X-Gm-Features: Aa3M54ryo4eEvxRSrP3fuGTJdqQ5hEMuav-o45OPU9cWmIA-gLixiHe36J6mfz4
Message-ID: <CABgadCtm0EpGAXfBWpZxM=VYYsaWoNET6hQFJKaejPda_KBq8w@mail.gmail.com>
Subject: Re: [PATCH net v2] selftests: net: propagate arp/ndisc test failures
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hangbin,

Thanks for clarifying. I'll address both exit-status cases in v3 so that
an earlier verifier failure takes precedence over a later setup abort
or a request to print help. I'll keep the pre-existing issues separate.

I reproduced both cases on v2 with mocked setup and external commands.
I haven't run the live namespace tests yet.

Best regards,
Qipeng Ding

pw-bot: cr


On Mon, 28 Dec 2026 09:04:33 +0800, Hangbin Liu <hangbin.liu@linux.dev> wrote:
> Hi Qipeng,
> On Thu, Dec 24, 2026 at 06:52:11PM +0900, qipeng ding wrote:
> > On Thu, Dec 24, 2026 at 05:06:35PM +0800, Hangbin Liu wrote:
> > > Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
> >
> > Thank you for the review, Hangbin.
> >
> > I also looked into the two medium-severity findings in Sashiko's
> > review of v1. I reproduced both on v2 using the actual test script
> > with mocked namespace setup and external commands:
> >
> > - With -t 'arp help', the script can return 0 after a verifier failure.
> > - A later setup abort returning 4 (SKIP) or 2 (XFAIL) can mask an
> >   earlier failure.
> >
> > v2 fixes the original false pass when the test cases complete
> > normally. A candidate EXIT trap preserving an already-recorded
> > ksft_fail produced the expected exit statuses in seven isolated
> > checks. I have not run live namespace tests.
> >
> > I also checked the v6.1 and v6.6 release tags. Their versions of the
> > script lack the lib.sh prerequisites, so a backport would need
> > adaptation.
> >
> > Since v2 already has your Reviewed-by, I would prefer to address
> > these remaining exit-status edge cases in a separate follow-up,
> > unless you would prefer a v3.
>
> For pre-existing issues not introduced by this patch, I agree to fix them
> in a separate patch. For the two medium issues reported by Sashiko against
> this patch, I think we should fix them here.
>
> Thanks
> Hangbin
