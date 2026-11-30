Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066795;
	b=cICOcifz+6ZggbUrtkKb/AocKDCBT/rnjBIhzYJgwhd2rFxDURImx+eb8/6cnEkEHVCn
	 fgWy+MIh6YMRl0xHRGMdwSEaJWVpz/fkhPuWOw9bKvNCnlYwUnTYcemlOCOk2ZmHAdPxH
	 V0upv2dsF8vL5p2Os0vgtSxSF0oDzkrN8AeaAGTZcLY94jHp/ebFAVJYYE0c+PeSfYCi9
	 9PXmMxUtKkgbfsqljNulaV1lm8y9yHef6ET6jmWCPE8cHLlaZClmP4sXhA0YbaPxObKIb
	 hM53daQEzW+dZDEkPD7biKNfb3n8O7fpWBigi5JPZgOTVf2j3hfzjiPOw4sJneSKPbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IxLjqNZhl82TbkY6kk+Ng6jiaevJfs3ZJXfNCIMaJ38=;
	b=TN0V1aL95f46URUgsRv/Mh0XO7HwQHZszWWK/wfUyTNcWCs0dqLZVA6jDqzU//mFcYCS
	 2IeNpF66YMH5s6h2T4fUDNSHDX5zCliwj/it2FriSobl4K23ZtOtmpjU1mMGJRb/TnLVU
	 BJZJVL+uIHDhCwyu1LahcY2OLTEWCata35AMXINHJrdar65JEwLFHdcMtA8tE0BeDK6NZ
	 +kBsng+VG90bHdYBetzdQRpxXIM4tWkCPRMLqHnpsTQFTOCIqDoY1C7S0HfOOFppQ50+Q
	 +IGjmcRbiwmdVXCHzxhYp+6iyvKKC6pcDYPneY4+kfr60d7BC7hTEjbmlwm19ZK4IQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=PZlwKp3q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60636606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60636606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=PZlwKp3q
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so6914694b3a.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066795; cv=none;
        d=google.com; s=arc-20260327;
        b=dtdptHJZI9ZQ362Zmduk0M/IShi1qd0kv6soQX8C0Rnt/figt90PEbSD96Jy05WskQ
         5hbYfDDpYfIRntHSWizUsUo8Ljd1fpnNk7bzpnWEbIJ8/pEheugJpY578gTyCFWzK4Ql
         qNWOh+SxzEHKzBujNbp2fe33bLOXwV+mIWQbtm281hYxFkKVEJG4e/9JMrMZiSNCxF/H
         t4sn6KNsQEAnQqKqD9w9suDdvOHNQjE0cpIjlP6SS0HDZH5fKy6vKKm0eCGay6ZJvlbZ
         YPXtqv+48QQtYwR0cntQCN7jMHpulcBXFF20KfeHKRKnjOa8eBtoBwALJhDhqlvE50az
         9aCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IxLjqNZhl82TbkY6kk+Ng6jiaevJfs3ZJXfNCIMaJ38=;
        fh=dNdBziYFWTJvUNGPmK9o32USGyAG5bcBrw8+sDj1tbE=;
        b=cnZ6jHyun/10lcPSu4sWDcobqYIuwLoEW47glUwysofbwMXYe+8Dlk/NuJcc/CCX76
         WpNdpFBb7uoUXnetcXnrA7RzpNxkrFiadnx9M1TOgAMhPE153UR4FUJJdYev1T59DY+l
         uAqM36r1wvufW8F7Qq4ekm0Q718oNkoYKQ6uUYGlB+Ix6GeWNMMa3rjhLy0Ksp4MGxq2
         fXY39lwFDfd6fVPBDW9IK//Q/U7CnC/kuhxmRJx9UAm4L6jgywLdzs4H5i6AvEvNvOZ/
         r00ogtlUqw69asyQwTcTpcNexJ6Lun5mNpPIX+uyzRdbJ7hzPAYsG4NQCJmlV1apDamL
         d8Cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796066795; x=1796671595; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IxLjqNZhl82TbkY6kk+Ng6jiaevJfs3ZJXfNCIMaJ38=;
        b=PZlwKp3qyK+ZnGT9SjsSqmOH4t5q0GEramRQrDd3lOX/4cxl/o1ArArkgTG4DkJpbe
         DZq0HA2lbcEm4oaIXFDWtW0rkmPnkOvfUlphAOxml9jKCE4KTiGVOdqeVuIEZd+spx3E
         CRLqv3qi2FF91xZKXnI12zqX67EpNTQu8Ynvw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066795; x=1796671595;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IxLjqNZhl82TbkY6kk+Ng6jiaevJfs3ZJXfNCIMaJ38=;
        b=OisoGjWRYc9TVZMYhhZD6Y2pVhK/mhjE595k78QuXGt1gYSDuTjnOsQ3v/jbDoxmV4
         nzG/9za0oWt0K9TSRJ7qb9R1e3yMdEBjLDwXdBpKlaX7xNo+PvE79fXls59eD2/nOdgJ
         U9KHdySABqzpyoNPEbgbl0CpUVe0WMNQJ4xztrgG8pY+lMl5SRXyrKzM/byOBy222Pnf
         WHqx9zJbOxLBC071Z7m4NWU62wRSX/mY3P5F1bInnTk/7SG/sh6T+2+GaIbnqfFincCd
         tJBw5nZ0BoiM8zM6suK1VSyy00il0kLTX35W8JeV0qQK4Gm8xYoyHMNx61mFp+liFAE6
         G5EQ==
X-Gm-Message-State: APuU4Z/AM87YQ+XxuW5/5xiLq1+955yPX02QrY+ZqLbO1GVeVQhz2vpu
	WaFZakknaoPlcaa1SvUWHAcKmuqaYFJYqnAdA5pnJYlzxKRj2VLWJLJ2Z5EMZijISlsa/udsiol
	CeDS46pW63tQY9tVzg4XM6Sx/877lWtcNArXSNANP
X-Gm-Gg: AZFdTZem0r0Khs4gPr+L/6exJmcHMQsCs4zsiwSWTV5RG1jKtA06F8fDoJJH4LUTdcU
	L/eam1tqu4ozTUk0HW4J3wnEepkIn+njB2oPPCjswaDCbmqFm/+wclI0mLTLDuncpCe1qdy9CYS
	jE2Hcr4Lfy8bGofjgGSJNUiWwkzwxBtBlFDVvFlEOHKFaF2PUd6XLXmyUrMhVaIMvF7Bt9pkCih
	SWTieqqQddojdl+Sdynb5nFiGwh0XlM4F+AKeRLTSkvzHseThc4C1qnfnN4m57TZlEcgkr/FA4t
	88m031CTMUDK725Gly1IaETLHYz5JU1phpT0Ob0oJfFJ3XifdYws6m+AaXXlURkmb1OWP0Hm2s4
	fIQd2tSAzP7Hv0mUOHz/Qo+braTb8OjvqL7p7HUM1xKdtzWyGf9Wz5eT6WpstTCRMWBnkas5tnR
	j29qVp1In8Q/xDW0wABgucprFcWdm4Kt7jNpl7q4C4S2Zqc05DPW6jjmssbi92DNkCRee0mwNT0
	n6kKv1Luw==
X-Received: by 2002:aa7:8882:0:b0:89d:e6e2:b2a6 with SMTP id
 d2e1a72fcca58-8c87ce33acamr34482563b3a.45.1796066794762; Mon, 30 Nov 2026
 11:26:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com> <20261130123028.516696-6-jedrzej.jagielski@intel.com>
In-Reply-To: <20261130123028.516696-6-jedrzej.jagielski@intel.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 30 Nov 2026 14:26:23 -0500
X-Gm-Features: Aa3M54p8g7ID4B1QgjaFUFiZbw-6iCFLyX9NX_4scT0ju9MLPhjOOaLOeB41Glo
Message-ID: <CAM0EoMkS2zmO001h7cds5onEzg1HB4ssQnRyvjXVAUTtfBUm4Q@mail.gmail.com>
Subject: Re: [PATCH net v3 5/5] selftests: tc-testing: add u32 skip_sw test
To: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, kuba@kernel.org, 
	jiri@resnulli.us, edumazet@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:53=E2=80=AFAM Jedrzej Jagielski
<jedrzej.jagielski@intel.com> wrote:
>
> Add a tdc test case checking that cls_u32 honors skip_sw. The dummy
> device has no tc offload, so the block bound to its ingress qdisc
> counts a non offload-capable device and a skip_sw filter cannot be
> offloaded anywhere.
>
> The filter add is expected to fail with EOPNOTSUPP (exit 2) and leave
> no u32 filter behind. Before the fix, skip_sw was ignored for u32
> knodes, the add silently succeeded and the filter matched neither in
> software nor in hardware.
>
> Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>

This one looks good to me - assuming you did run it. I did a compile test o=
nly.

Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>

Please dont resend anything - wait for the sashikos to review.

cheers,
jamal

> ---
>  .../tc-testing/tc-tests/filters/u32.json      | 22 +++++++++++++++++++
>  1 file changed, 22 insertions(+)
>
> diff --git a/tools/testing/selftests/tc-testing/tc-tests/filters/u32.json=
 b/tools/testing/selftests/tc-testing/tc-tests/filters/u32.json
> index edc5148a8d97..a97caf9ff85d 100644
> --- a/tools/testing/selftests/tc-testing/tc-tests/filters/u32.json
> +++ b/tools/testing/selftests/tc-testing/tc-tests/filters/u32.json
> @@ -424,5 +424,27 @@
>          "teardown": [
>              "$TC qdisc del dev $DEV1 ingress"
>          ]
> +    },
> +    {
> +        "id": "a6e9",
> +        "name": "Reject u32 with skip_sw on device without offload suppo=
rt",
> +        "category": [
> +            "filter",
> +            "u32"
> +        ],
> +        "plugins": {
> +            "requires": "nsPlugin"
> +        },
> +        "setup": [
> +            "$TC qdisc add dev $DUMMY ingress"
> +        ],
> +        "cmdUnderTest": "$TC filter add dev $DUMMY ingress u32 match u32=
 0 0 skip_sw",
> +        "expExitCode": "2",
> +        "verifyCmd": "$TC filter show dev $DUMMY ingress",
> +        "matchPattern": "u32",
> +        "matchCount": "0",
> +        "teardown": [
> +            "$TC qdisc del dev $DUMMY ingress"
> +        ]
>      }
>  ]
> --
> 2.31.1
>
