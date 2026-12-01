Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114565;
	b=p0+4IcxAZN8UFctGmHhuw8CXgx3tPlglvYY8HufJfScsVo94V64ZIRcBzbFeZdrDrKVi
	 eFnwhnspsSogjJsOHQkUJMAOi3FNJ21pYNoImhGjBPfmDukzdAHTt9449C4MIwEQFrVAM
	 bPYkplXuQKScf8JVeDpsJZC46D2k2uEbeVchh9PJRMWRym4fIhz9DxQNjG/9Ys4GetVru
	 F8lFCHMIieM23qUDeKtkxxlxaLXy2ey4T3uH5j8c5nibH+tLL1huKjJSKRrRyIU1NSDAH
	 7FBLPy/3EzwyLF7FvTkK0z8UkANSPz+UQ06Uy1udkbk4eIYIcsLQrzF0RxKVdJq/gnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114565;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hORzUkFjN36/LE0rITtSf54kElrNoXEMZuwo2zq/8iw=;
	b=xxw8X6sCuNYSEYipILSwMFg6ieGdqX3y3cjPaZb+oNwPfwyryrlvTRc4yALsQGu2x5CS
	 0u0bPjawVeeuw3WWMoEosGSu8Jk9Inp6UzQeVSUcyK3NPdYOWJTHSXnTdpoSRb4pu+0gE
	 EtekIfmlPEhe1pXzEVlpOe2Bauqw1sFaaVdaHs4fuVH4ULNoiQNkCpZ5qHKz4DLGG6T04
	 to6nDpgbJ+psBOHI6E6zqf/F18EoMMH84MWKjv3EmCjR06YMz/+ixRB6F5v8XOUIPLyrV
	 dLys1whyx8fyHV7rvaums1D4slLPqnPrVzSK1WkAUAbPm1mkHRfbhunSQEmigHQJA9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VLXTBuT8;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YCCM7+gX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D443606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D443606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VLXTBuT8;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YCCM7+gX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796114563;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hORzUkFjN36/LE0rITtSf54kElrNoXEMZuwo2zq/8iw=;
	b=VLXTBuT8F7YJcGJ+vuFCaerKaGWpPmk1Xr2nK0ncXNZQ25iwv9LPcAQcMF+UKfNS+bPQD5
	WSUKbOOhcVyTs/xuTWtRzxHA8vmknSu7r51cR5Ke9fTjGzZTzyIxALBg04qjo32Gpt1N1N
	ElEJ4hCzVKfRS36xG9R31PJODVDsUW4=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-301-l2y9sFSXMsyy7xx-FUHdFg-1; Tue, 1 Dec 2026 08:42:41 +0000
X-MC-Unique: l2y9sFSXMsyy7xx-FUHdFg-1
X-Mimecast-MFC-AGG-ID: l2y9sFSXMsyy7xx-FUHdFg_1796114560
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-492b5408dedso2668432f8f.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796114560; x=1796719360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hORzUkFjN36/LE0rITtSf54kElrNoXEMZuwo2zq/8iw=;
        b=YCCM7+gXMxs8pfHLXF1JRqGnCBoZw3ci+DPyeuxgn6Ji+81VIXB5XBCW9h1qGVq1hL
         yB/ESqLxnGqAr13aE3NUVHPY+pObNoVwsvKMjKIK32hEEiHnptDGl3O//Wql2wYACvnL
         wRcyDfmoSrj1He1BedLBoHCQs0g+zvArtxiDxPxKL7nQc4qor9lf/bFvtiCHfsoSIAZK
         PQcHuuyDA6SmjMWbypGTvqXVPRYa1U4jECAHpJuTDW5I/aT3JcK6alJJd++3PcowhfRD
         PjPPxM2sYh1b3NSYVbI4+OrSAuWCjtaG0ap1QyXsEAOCIGKqOlU4Nj4wXJNPi5tQLQYM
         ISPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114560; x=1796719360;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hORzUkFjN36/LE0rITtSf54kElrNoXEMZuwo2zq/8iw=;
        b=D2t3n/Vj8JToHXr0o2fqg92nFl0Zr5vI++28pUiNaFDi9J/hUx3ZAzDnluhmiDRqNy
         Gltps3yma01kOtbcZAOLD9lG1bWObSha1KaAfG9qFqaNmJySNkO2+5b4rdV9be2r+guo
         TLAWbxBvl5wi4aayzsuN9FLhSJlkbO81qS9+AFz2/FB38WNqsAr9sFlW9//Z8fCIR1Ve
         wVzw5hHavjkJGa75SA8uV6a/VTFO7DhkfUD9z4wstlPHdmHY9zdebyNsuQ8VQF1E5dhU
         3GXfOTNEdHOwGdBh+tY5wX7iSlI9AcxUol9oBogBQcdiF5+alIE47QBV2govMNokhGsi
         Z9Qg==
X-Forwarded-Encrypted: i=1; AL+hErHh/wRAcbRCanrMMZ3C9c9fBfIoSkjgCIGmrr17RS2bCJC3JPyuUsyLoRwyESSmYxUkVtyl55M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9S6fPVd+hvXrmHww5q7oWwIlAMw6Ved0QtMqRK/obwNbTv81Qw
	rdxFr5iyyMOLPTYoqsBfd1DM4dAwwwOa3pEoCOLrbmS8b70ch0Hku+STbP9maOb1bilxkStkHOS
	ynDeUA+YBeXR9aBnr6jgeHdHU83gA/7KqtpQ2NLKalOTXPVU2OlMeEHLNLA==
X-Gm-Gg: AZFdTZf2lH99DJR+Bhlia5piBEUa6Y68Pi5G3hvawYGqkwK98wNaTWe50i3lYMVhjzn
	EK4d4MOHqB75Ig72Oy66I70/GMacYUV4g1XBnmNwm2FBW6iGoJSCZunfiSXDD3FPkh9VsG6NH/o
	cL49hBG4VE1DnxavHcAfnPxfT89UIYFXdTZC5HtQPb++NMaGGcfLRYyilkHfIavcfFFUbPHawRk
	D3ih8NrneUKTqMS+zz2Bza8wEhrjecdKWMLLT6/FHgTkrvKNG8B1IUwYobQRl/LhD+CMH+HXII2
	kc2Kgyrm8n04XcxOBCGmzxFzs1gfjsy7tyWY4294BBCDrM3VZ+Y2vZt5esyb7IYaf4HD11fDFNo
	f6N9fq0nEa2NqTviuVC1tcNIywuwXDtBVqXhfYiL1qJkGRw==
X-Received: by 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bb88820687mr828088525e9.29.1796114560408;
        Tue, 01 Dec 2026 00:42:40 -0800 (PST)
X-Received: by 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bb88820687mr828087875e9.29.1796114559939;
        Tue, 01 Dec 2026 00:42:39 -0800 (PST)
Received: from [192.168.2.75] ([46.175.183.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm845435905e9.2.2026.12.01.00.42.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:42:39 -0800 (PST)
Message-ID: <f10f4595-2298-4a85-8aa7-dd532eaddc06@redhat.com>
Date: Tue, 1 Dec 2026 09:42:38 +0100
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
Subject: Re: [PATCH net v2] dpll: zl3073x: do not block DPLL callbacks while
 PTP ops wait
Content-Language: en-US
To: Ivan Vecera <ivecera@redhat.com>, netdev@vger.kernel.org
Cc: Min Li <min.li@microchip.com>, Vadim Fedorenko
 <vadim.fedorenko@linux.dev>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Jiri Pirko <jiri@resnulli.us>, Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
References: <20261125154245.205758-1-ivecera@redhat.com>
From: Petr Oros <poros@redhat.com>
In-Reply-To: <20261125154245.205758-1-ivecera@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/25/26 4:42 PM, Ivan Vecera wrote:
> The PTP clock operations hold the channel lock while they wait for the
> device: up to 1 s for a pending ToD write to be applied on the next
> 1 Hz edge, up to 1 s for a previous TIE write and up to 3 s for a
> previous output phase step. The DPLL callbacks and the periodic state
> check of the channel take the same lock, so they wait as well. The DPLL
> callbacks wait under the global dpll_lock, which stalls the requests
> for all DPLL devices in the system.
> 
> On a GNR-D system with a ZL30732, device-get requests for both DPLL
> channels and for a DPLL device of ice took 950 ms in median while
> settime() ran in a loop on the PTP clock of channel 0, and 2955 ms
> while adjtime() did output phase steps in NCO mode. With this change
> they take 2 ms in both cases.
> 
> Only the PTP clock operations use the ToD, TIE and phase step
> registers. They need the channel lock only for the channel mode and
> the list of output pins.
> 
> Serialize the PTP clock operations with a new per-channel ptp_lock and
> take the channel lock only to read the mode and the output pins and to
> issue a TIE write or the first phase step of an adjustment, which also
> steps the ToD. Wait for the previous TIE write or phase step before
> taking the channel lock, with tie_lock or phase_step_lock held, and
> check the mode again under it, so they are issued only in a mode that
> supports them. The phase steps for the other synthesizers move only
> the outputs and are issued in any mode, so all outputs get the same
> step even if the channel leaves NCO mode meanwhile. The lock order is
> ptp_lock, then tie_lock or phase_step_lock, then the channel lock.
> 
Reviewed-by: Petr Oros <poros@redhat.com>

