Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797588586;
	b=zFfVK4yKdGF9bktquQhv5NTTDDp/QcRR7irziQjVuL7oilKJh1zFjvDiuVMXE9G9RFP/
	 iqLesDenlwZw5tRAYtorMK5VgLRfZyk+GhOojQhF38710prgyjI5P21xSjjZTIkDkD8am
	 ev45fejDwFx0zIsK86TCk2StPm1rZgtEJf4IXoQOlA6ugLLtLXHKlDjC55aoPsUphasCu
	 nE3Hiy0TIARsK1tcCKEWVGi5gGX7HbNvOQ2ImsEdZGHt5yC9ovz+sT+hj6UHKmPTfTtZd
	 uNMlk79UwtbMBHskTrqlPvLsSZD3mL/WfirWZTzwWXEjGO3HPkvMTKfcVAid9rNQPSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588586;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=XRZ87xuByXDMYw8Aym8KWSXzQCJDhd1Vs5LSxOR7R6s=;
	b=L8wdLvfLSAyDTh+hStaXDwU7TsuRoiVu6E8AK7CG2wM9enG/AHRw32ZfkIRjHYEqud7j
	 d3eHscJuNlkNDpm+aXk4a3exOr/QJyUSZdii+WTW/vMlLLjkbrbslONjOyBAj6447DV0O
	 eUAB6uzvVBZvCgh28UPtZp0hLizSX+Gx7TDoU59iaqBk/SIFnKewjHqOOUK60jzWtuntm
	 MX9w/rbdgtrxf6vNFe2SjkZH/M9+S4H5jQSjXtecjmYOOdHHRdBbS5+b10Ss7ujXZJp86
	 liVBi3lXS/XuAHHl2laPjyW5GY/Y77rPAM/QUcrMBM3vdi5UCzYaVWwzJ0MuDB9x3UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="dSaL/Itu";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sIavK1zR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24229606A33F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24229606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dSaL/Itu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sIavK1zR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797588584;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XRZ87xuByXDMYw8Aym8KWSXzQCJDhd1Vs5LSxOR7R6s=;
	b=dSaL/ItuHB00laR/XkKTVC5a+ziSIy3TG6rcAG5CZh+5sRbN1iIFjgwliD4XXrT7xX/vBA
	2NqFZ0+h2C+uo50c0vUQDJivDazpvsjFWSYlXgqW1QQlr+6PdH8wD+cW3z7smOgD6nKquG
	laLT69MpEBFq6oRs0KJwdY8263XjxC4=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-101-Z2S_jXBLObqFoytCUtL6ww-1; Fri, 18 Dec 2026 10:09:42 +0000
X-MC-Unique: Z2S_jXBLObqFoytCUtL6ww-1
X-Mimecast-MFC-AGG-ID: Z2S_jXBLObqFoytCUtL6ww_1797588582
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f1f2ecfso51125785a.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:09:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797588582; cv=none;
        d=google.com; s=arc-20260327;
        b=QATjp72o+gC5gHDfCPMGhlK+aNDrzoTIDC8jJQPSj/CH3GlSsYEp74qmyepIBwio8i
         Di3Ps7DNrCD3+s49vFNXXDcGMI/hnziET++reHhkjF9B67HHeiFDdJYFqEiWzAODrt52
         gPZdRtT2U5IpuE6F9RcFT1yiyZdYbi6xIQ5Zgrf7jYbtoiBYC9QGkHJLUQuzTlpRq5Bg
         E8OsnCUv3b7a7t/t4VeDt16JV29SMVxkvSNcLw7hNNJQzG5VW999YOUCK12g9q1PllQU
         ooIyfqB33zxxqVkSU6jNon+SOZ8d7X6iEvtVaMFU7y0WXWu4YUiIWlwR2uFtZF4BRb6D
         AKQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XRZ87xuByXDMYw8Aym8KWSXzQCJDhd1Vs5LSxOR7R6s=;
        fh=OmXi5vh9gWyvmYohOA4rlzuVTfMsflQ3i5QZKtqu4u4=;
        b=hahA4tbY8Z3naXO3fdV2lS3phiQPuHdgHAH/D8mwfXvUttQZeHxlk6qszJNz3y/to8
         aJm53/w6H8xoO7I3iar3ClVoL4DWCUl47q4/alrfWtsD9fE3xsKZoric3GAAKOh4py4N
         7sSliFQNd/cT9Wdgo9uS35mZmPuQxQfjUl2lK6BQO7BkQsNY+x8mmkqi1fPiUOfyLQlc
         fXaYxj4wKXRuJ0OIRTbsQ4c1G3POJYYVnzWl75R7NtEy2Rp3BeePlj61Tq5GMQTXX1Ct
         KwPptSG/+rjO+Wx0VHAonWpXzVXTxdu9E5td3kEUeUgJWn3rkFcIKKBRlN3XZvFKV/W3
         4owA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797588582; x=1798193382; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XRZ87xuByXDMYw8Aym8KWSXzQCJDhd1Vs5LSxOR7R6s=;
        b=sIavK1zRiKpTjWedwS3+8SPxXo/vvFk2FJWaMPUcys24ayq+5eA0cQuYhW+eQGEH5v
         ZcPNwhjDoVIh44TcKHsftfGi+oyc+0nZprMm2b+OkpPrq8E3Kl8mhiJv60s+RRTg0ac3
         eShCpxpIvj93kOvVkD7kN80FRhj+uLlQ/kMjqjarpQg33z6+zVkpNiDfCdELrxsQsKLR
         BhPziLsS7H5SopCykt9jyAUM6h8avlrnfkNPh+JSERvjzI9uQjOuNH83afem6B+3fiVy
         AJsTOmNeNBx7IguxSWMwYNk4VtLNZX0PGv5HO5/RZFyHe3JmGfK9V2s9Zg3p0EUfInXF
         5n/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588582; x=1798193382;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XRZ87xuByXDMYw8Aym8KWSXzQCJDhd1Vs5LSxOR7R6s=;
        b=UycBntxmEvImRxaIjFfflQCjF+cGZ/sXqQ6g6UlBvczo9evqNlbaIR3EQb8w8OO2bG
         UEFlp3RofAUMGBPLWcbmSqyiu/ncIC9bD6fcuJ3qu0DvtkmN+TGSJIaMHi2cGTMwMftw
         6nijhr6LE72z8icY/vbA02v+BkJ5ZQ9JRlfOauHTK/7GWy834B6SsK6yTTNVhdwr64ZO
         tcvrGcTdc/aMAY5g9Qu3t7TmliRwRM0ySw+679zRWSHs+0H6yuxO8LNYaZ8YEnzxvVsQ
         bVVpev/PiJ8Cm9H/l/0MeRE6SqJ4s9UtqoelmrBfJ5jSKXz5OUXvFxw3HFP/sKrYNCPG
         GjQA==
X-Forwarded-Encrypted: i=1; AL+hErG3oZrAGyKLp2iEHSFvDHzx6DRLPdQGzsxiniTpO2Qf0m04NuIsUUB/Mu6SLKpoWjDbRnH1QrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk8q+rbXQDIlbgzSjiIuv36YzUgwfH5I7iC/VGbHy7bUmMmjFI
	Vqkl22r3BrkNzURAr6E8a8oRsOpfFfUsMfnj55XbFgNoGaEs4Bip5kWZWjMtS6GKa0Fvy7gaYcw
	/+kKqKN69/YN+euIuLhxa0fNrRCI33MuYq0ZfWVzlYbaZa/2NvzGeQW4JwO9BbvZ5ksfmeK6sao
	G4GapQBMKpoRqdFE4wWWNyOTbCMqVU/84h
X-Gm-Gg: AZFdTZdX7pmZVENnQH8dUKA6bQjGZo2zA58zvUUT59lpGDa8ysSACFHW40md6GjTr6p
	EMbjcOT/Vb2TFvv0MgN1lSBj+wvwu9RJRK7xxRLuItIYc2J2fVDjZHgLD0iuOg3xadDCvDW66bG
	kfxuazgQgR8dgHOYDlNlcUjqfpBSX58eH9WYCmGsxcNF2//6dlVMWPWQHUskKdrfB+xA==
X-Received: by 2002:ad4:5d42:0:b0:923:c21e:5b1c with SMTP id 6a1803df08f44-924535f27fcmr110551026d6.5.1797588581884;
        Fri, 18 Dec 2026 02:09:41 -0800 (PST)
X-Received: by 2002:ad4:5d42:0:b0:923:c21e:5b1c with SMTP id
 6a1803df08f44-924535f27fcmr110550706d6.5.1797588581427; Fri, 18 Dec 2026
 02:09:41 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215110149.39630-2-sstamou@redhat.com> <20261217172743.116394-1-sstamou@redhat.com>
 <ayTkc0rfokDCkoYw@fedora>
In-Reply-To: <ayTkc0rfokDCkoYw@fedora>
From: Stella Stamou <sstamou@redhat.com>
Date: Fri, 18 Dec 2026 11:09:30 +0100
X-Gm-Features: Aa3M54pPv4c2Ci1TV9Kq_Ty_f58D2EC_eOoX7aloB3n_CPSOvLT3yTfVC4-ultQ
Message-ID: <CANf_8NFRROq0GxwYbLkcxmENr5XAViubCWqTMgDTABtxF5BzQA@mail.gmail.com>
Subject: Re: [PATCH net-next v4] selftests: net: nat6to4.sh: clean up network
 namespace on exit
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: davem@davemloft.net, edumazet@kernel.org, horms@kernel.org, 
	kuba@kernel.org, linux-kselftest@vger.kernel.org, liuhangbin@kylinos.cn, 
	netdev@vger.kernel.org, pabeni@redhat.com, shuah@kernel.org, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hi Hangbin

> > -ip netns add "${NS}"
> > +ip netns add "${NS}" || exit 1
>
> Here is my bad. I just checked the iproute2 code: `netns add` always
> returns 1 on failure. So this `exit 1` is redundant with `set -e`.
>

Good point, I will keep just `set -e`.

>
> BTW, please do not reply the previous thread when you post new version.
>

Ok, I will send v5 separately.

> With that update, please feel free to add
>
> Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
>

Thank you!
