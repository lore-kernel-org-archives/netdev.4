Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797786662;
	b=nKIz7SRzia1iTbFTMQjVOcOidMnCbX3ShgqVP8USx9wkK42ejHx9RwN3PqOqCs5rS5pS
	 TBDXdDsbuew21gFIVYv34jG1z6fHWXCdl/rTfkJ6gqTpe+yjNLh9Bie3y8JRZOfq+QtBa
	 m09IvfdTi8yXLp8rUUVnrKac9qDlTfdragsLXo4g3fCzysCTg1LMKQ7gtmxBoX7Z6X+x0
	 DNyGlxTqDbl7Nv4r6g2s0E++8OlnqIepe58iRzsqqymg2v2g8kaowGZ/fbUHHLBx0S8ll
	 Doh7xfWDKHPAn9ccL2oC4E7YZlozsMk76l/l+rxLEQQhEbHpuBUrS6vvS/Jhpnr/zyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=MIlaLxVBUSTe8s0p/eKta+a90BdAbM2m0azStrx06QA=;
	b=knJc7S+KeRdtZ69jbm+T8C2siOcV9KQEnCHmKtkYpgsXEA3OTMq23aCcSmUQ52WBM6gr
	 xebQyIFCrfKEiT1/2iDjXGRhLk75MO1KIl+9CrEXQZLZPLklxFirPVevWaFyjeQPZ9HhC
	 /vc+OOu5TdDmn8+nmNQkRt6l+xu0cHmEPke3PjC9A/pFncNkXY0yqhYA1zsDnxxVpSkTu
	 2xYWG8tsXTAsZsn418RyqFCrnBn2Gv4Cjp7C0ygcLMc+wH2hky8NgEEOAYn7e5LDTkF9H
	 paX9dQGYCFcp8SvBySUCyircxvMO3MNFQGFJgRXFRgS57MnRw2/jBliTCoXDHOTAMHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2TEpAWg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A0E606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2TEpAWg
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so18687871fa.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:11:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797786660; cv=none;
        d=google.com; s=arc-20260327;
        b=CnXRDdivcnEChqro78Xg9j4JZroM2nteoJaDoIFeg5kqoBIgg2vaHpYi6Tw18EFzSa
         bv1XCUIRzPzMCdmEqI0U8gM4nt2bFxNjTDdVEWciB4PhZLkaxzOMerpLcGmGU3/Ko3KQ
         MW10PaN/PPP+laiYT/dfYtdoHFFgCDPoZjcpYaakdah8L3Gsj1X9REenvuplPvEzrXN9
         YDgQLMyqXwT9h5OUkq/CsWZiDj0jNmJ32XgRzC+ZD0YWdnrn3QxVghuewLpEQlpwOa1D
         1ProstfWgwycKw4s/kzaN19kgiQ84h7ES1FLU4ZTnspY1ZbxDTuxyeYxhzO1BCf7jCBI
         J1ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MIlaLxVBUSTe8s0p/eKta+a90BdAbM2m0azStrx06QA=;
        fh=ILagw2ezPJnI6A2wvFQLotf2dzrWIMIk8JFDpuY5nKk=;
        b=TCiJ5FMSEu4PhVPoPvbvYKuTvj76OqUF2StlD8PipAR9Ncs/oTL7C7+vnBJJpCIbGB
         jQvs1iHuCzNXgNJRMnKIq0pRFzg62T2bs8xpn3cvTqUMqUEVVsGY26NW/D+LqNT7dR+K
         HDIjMITHLEa1xUE6Rc1Uw8tKLbRWneMU7K7VDJCs/P4zXlB2KINr/L1WmOxpwibVD//t
         qcYG6DZfa2h6+Bt/TpZxTlXDUvs20EftMSKh2qPuQQXctSSkYb4+XaOh1feQ8QuSeqNq
         n/tblCCI7gsuyEiAG7z/98T5blgrSJP7EiSAynUCMwnu13eQQXZ6fJmYgjvhaMprz6Np
         2rTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786660; x=1798391460; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MIlaLxVBUSTe8s0p/eKta+a90BdAbM2m0azStrx06QA=;
        b=B2TEpAWgaFt0QYUn89nRPAGkmCGmRjYqD6Xl51785+wTuGlO+26+WQHkUyLMTbcnNa
         fEJuJrGYweSardfdoHfrgFrZSjy9b2steWJVQZTWR3IsyD3GFBSUS45BbSyf+qo4bFHN
         R9J9YDVyXwqX57c36mO6G+X/GD89TBYhBqcEPNKXqI1PuAVqFOpZPEHO51jk5j1UxkUk
         n8te/Gm1tfNwYlRsRA6wbJUd0tiaLAIfW8NOGy77/XPAZYFAhVc2MWOJg+j3LxN5lT/R
         FsJ1zdgke7UWxTP9W9kh3aFDVIQ/8fdONU8brRXbzvsTvANvEadQpjJ4rVIb2ZnqNA6q
         zr6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786660; x=1798391460;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MIlaLxVBUSTe8s0p/eKta+a90BdAbM2m0azStrx06QA=;
        b=VMCShLNeXN8KhyPOUP6/q2C6oBHnmIv3FDjQdTpPOfweJlyWXFJpKlPm8V232iyl+3
         Au+wPxHwRx1HspSaQ4jWux4T2Oj7ZYvKIuhiRbna8ycDMZFDIlkghXu52NjEfHnoxK3K
         pjV9wZdqsiLdK1qcXpOkn+nCsCu5UHn/eUyEMiQmCniNmskmC9wE9iUPyclDNgGPkG8Q
         RR/sTHGsmhfYF8feGS8y4GQeVuGt0LfQb4n3lU0CLp5IQfX2MJRhYmhkBx3A/sUrtn2Z
         xUkHZ43fHsFvBQMz0YB5YmiJ14A7DT6/fLaT/KPb0grUYs7OLPL4VeOWDmWHmr9hDWKe
         uo+A==
X-Gm-Message-State: AB4q+uG7DwXS76NYsWJdM5F8fpIW7JTwR9WpzDcBdTZRuY5kyauuE7L2
	seV4i9G+PBlm4oxEzzgMzgG1edjcMLpyjiW3u1mR9/76XboiV3zi3qBw757tMz3AF2s2fznm41V
	BZx9NaFglZbYLJcywzDQ/8EDXw85m+qU=
X-Gm-Gg: AZFdTZdyvxu7YwpmcsDDzR8s93NB7AxoTURefMFrIe8HR92OE0wfi80NkowC8bqqr+f
	11hiWN+mKL9KoyAceY6R+qinbSpPls1FSRCXs4D5RJC0pam0k4vHli6MPRje3gf4p4ODg1xIwaV
	1saNfOYQ/aovESR4PUEY7P2r1O6kBQfClUSqJLp+BbUvaucPp+suJbXkyuJgT0ARAhGroqyj51X
	Io0+uUMzhFt9NLGWBfNdfhKma77XhNkwMs4jyt+ciLvdedC9t+ryOQD1fzsnlg0bmhTc6roRT1G
	iwoZBeFkRvXoqwP/9EsTsNd9W9sEtsv5pEP0Qi2tqm4qQn8XYdUnx8+0j0eKFYBXZoBL4Hrvr8R
	07f/Z+MvjCFJSs7muF8tQlnYVehQTUWK9/35mfSsB2goyznno4z1GHxXZAX/3AxgF3mUc22xXMb
	dJiLo3PNoHm3rMXLPc7H3QglUBp/BWqYmiXJlkVWzNHWgEF9fOh0XqOFP0CPzvr/7oOvB8nU+Z
X-Received: by 2002:a05:6512:2252:b0:5c3:9ef7:7531 with SMTP id
 2adb3069b0e04-5c5797efc87mr990952e87.13.1797786659799; Sun, 20 Dec 2026
 09:10:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210170758.5783-2-ahmadexp@gmail.com> <179726813419.3136.2443030531436709546@kernel.org>
In-Reply-To: <179726813419.3136.2443030531436709546@kernel.org>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sun, 20 Dec 2026 09:10:47 -0800
X-Gm-Features: Aa3M54p94MoAkUs5HiTxc_241isNu_goOZ1HZEZNJzB90dTvoiXwSjR_QMDgWOs
Message-ID: <CAOQiBWP-vXxeZp59hQWGL3HdPxSYpc-w_dSjNSjJLBHxpTMv2Q@mail.gmail.com>
Subject: Re: [PATCH net v9 1/8] ptp: ocp: serialize SMA routing across sysfs,
 PTP and DPLL
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, 
	vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	jiri@resnulli.us, arkadiusz.kubalewski@intel.com, milena.olech@intel.com
Content-Type: text/plain; charset="UTF-8"

> Should 09eeb3aecc6c be the only commit tagged here?

No. The v10 locking patch adds 1aa66a3a135a, which made PTP pin
verification call the sysfs SMA store, and retains 09eeb3aecc6c for
the later DPLL access path. The serialization test with concurrent
modeled sysfs and DPLL operations still passes.

https://patchwork.kernel.org/project/netdevbpf/patch/20261219143319.46964-2-ahmadexp@gmail.com/

> can this leave sma->mode
> out of sync with the hardware on ART boards?

Yes. v10 patch 10 programs an advertised single-mux route before
updating the cached state. The model now switches both directions with
one write at 1 PPS or 10 MHz, and leaves both the modeled register and
readback unchanged on rejection. Patches 2 and 3 separately address
the encoded selector and DPLL frequency readback findings:
https://patchwork.kernel.org/project/netdevbpf/patch/20261219143319.46964-3-ahmadexp@gmail.com/
https://patchwork.kernel.org/project/netdevbpf/patch/20261219143319.46964-4-ahmadexp@gmail.com/

https://patchwork.kernel.org/project/netdevbpf/patch/20261219143319.46964-11-ahmadexp@gmail.com/

Thanks,
Ahmad
