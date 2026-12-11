Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988230;
	b=hzjL9RZvRrX0+h0EbHFwDAduW1+ITL00dQsYDDo5ycIoVH6CC0khjahe6L6wz1JC9I0+
	 WN5A94p2nAe1MLiwg+CFmAxvsc7ByowIK3JBg60pIalKJZDDeby9TPuz7pfVqutG+wezu
	 iA0QvIj/xIGYLr4S5PLQ57SN1t/Dwnq2Et0QMfzQ9vlQL0oryqdySFrqjVr+YFCMkYlF/
	 3kyxyR503fOnhDo+in8j2Hyu4eLCz1efoq+MxukNf+xHI3Xpu4G4vlyoQ6C6y7pwA9UtI
	 iEkKtIH79PYDEA4MnnMGPc409TX5RJx25mxBpDpMGe3PSOd6NmGctiu08CeYvaPbiMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988230;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r0PiVoi6pNmpQopHzO2ZBO5bHvAP5A/4GWk183hxy1Q=;
	b=S7MtrZem4lHX9HPbMHg6ZJb2lmJL3MPVKY3UiFRgQc0f4VbZRxfPhtU/oaweWYv2sR/h
	 hOtkhy/vTUBMW/8I+VdT7Hn1yrekBEsm/bmnieOUuVmHTRvu0KzZ3Di+kIsXRPpEhGQtA
	 /juwNwbRuKyDpjQlnybymjzKuaMS/fqy/mNCdoCk6mBSBvIIcy7787dckr1IVfJyOlBD7
	 D6SkJs+kU5cHDMVw0YLjqrtUVRYgmOf0Svnd6f5sPyYlJxdhvjPhQNymVTQHg79/Fdz9e
	 jiyQnrEnAko4Rtn8E2aKSSc8x0dhpAQCMtw1ZK3lVTC7YVfJ8S80VdB7M1wVOZm2VvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GSHh03nT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mEOCKq4n;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9A7606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD9A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GSHh03nT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mEOCKq4n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796988228;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r0PiVoi6pNmpQopHzO2ZBO5bHvAP5A/4GWk183hxy1Q=;
	b=GSHh03nTO8cjCUOgvJPBv0zLQ2Ig7sQ5yNhvbwSKYf0FV/kOC0VXSieIJO7Y6yCn0n/yg2
	wnU8ViZzZ0b3fXd+/ik4c7zdCpuEWBFAK3ojvPNnvFG8gFk18Qpy99UrtM1cbEVW/+ovtA
	Zi+1ckFc2i4Ta42Ye9RsEJPAKPdMg0c=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-460-vrBcPV-bPh2bxSTI6VV2Cg-1; Fri, 11 Dec 2026 11:23:46 +0000
X-MC-Unique: vrBcPV-bPh2bxSTI6VV2Cg-1
X-Mimecast-MFC-AGG-ID: vrBcPV-bPh2bxSTI6VV2Cg_1796988225
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbc325f62cso4864545e9.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796988225; x=1797593025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0PiVoi6pNmpQopHzO2ZBO5bHvAP5A/4GWk183hxy1Q=;
        b=mEOCKq4nW5Fs2g5EzL3s+uCyg9JwWXoUj44aVS9kf3MFXOy6SO0e6FRI4fgKg50hnC
         kVLzHkF5dqRrb0JiYEFC010AxN83RxQ+YKOJk7KwXPy8KYHG+KJrOozE706rUl1dJO9l
         w/QSXLKwrCnahZ6N11CfQeFAdJMpdu1E6ffAPp/iwExUv5cI/1uc9k1vqYqAhE2OUOp9
         1DNxH15a9MetHB2TDnMKNADRr3YEhpCTOF8aOFD3149HQOJZERyZ0yT1T4j6aGEk7XE0
         Fe9QfrcK/kKNBgbMAbPsEURCy49yDj1mRJfN4sbmYBGcIP31oT12a085pA5GiW6POS3V
         vk7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988225; x=1797593025;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r0PiVoi6pNmpQopHzO2ZBO5bHvAP5A/4GWk183hxy1Q=;
        b=noaEM6SbyXK4zlwixPytFc/agc5GzxsOTVe7EkFH66P5x16jByl86LGqDBQC5Z2tgH
         Z8AonmwQQ3wLUFWbmytTb7v3aFR1Tf06MwRgr6iujTOqCcsS4La5v4GreVA9q991VYRN
         mYPVCauNpYAfTayaVMQ81Nl2d88GbqdInhgB44UgJqCZd8JUSzLVcH4cwTsvD9SVq0Jq
         g915otvHx2rgAl5S6DFfwtaBmdSQhRfN1ERGZZ0QM6ItDAcv1Dy/rRrE6jydslE3pU8B
         /auX6SLBgCTHoKgk8dh5D7ePVV6fzX2wEhHLr0uhb/0bdOQ345FmnPa4ryAvQQqFFbl3
         ZRUQ==
X-Forwarded-Encrypted: i=1; AL+hErFFFS+HXgemql3J6jQAs1Ek4FO6KlFENTisZaeZdRD/7LoAoq55iFADduEK+lz/kIRKMqmElG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+avgndOCG9sk8SnXGe4qiUUVIO/SyAXavN2i6zFAyZf0IdzsIN
	FjweJUaVCYe4Lw4lXHQiHL/t/U8+V2zw0ZYYng5pkQEn7LcIJY1BBmQvNvi3eDnMqFtowPPBJrR
	9ZWIsJ+J+YrfyYRWyJNQwO+vJR/GiOgoIBZCmEJV5Eatp74YTWDjU4ttH6w==
X-Gm-Gg: AZFdTZcgxHzJMG0qO3W1bvQScogDvbbsCOr51bIJYckej8+qiDcxJnG5quWt3jUJTtb
	jcNEkBknJNqH34rrQ8m0jWiNpobUK7lUzDnqAufWhnrkXvAxe8jI/X4AGp0Tpc4R6Vt4R2i2SU+
	MxJB4ur4xW9DWjtSikVCZcAF+G9UGQq2SN3WWDe6nEIUMlbGrTLINXPBt/ev5uGyqY6lyane0By
	wa5ffRtDVhuCsmaZjpFaY0q4YSgIQzACTHsv71PuBNqlT9Z+Z/hw1SYGXL8IbGVZ9jrqZyTptrf
	L/S862wJPlt3uGAXLZRDI/amuUo86GKYQSkjHbEjzjqO2u6rD3lM+5p8/n7ZUKGzAoxN6bPaJWW
	dn8TsS6DfC45xDCKCR+eiKMU5sbFMZLusdGu5NoozQfdYdw9jwrzhFL/RlYnevGNVUGDgA3m3oE
	FG/gviJ2RJ+AR/6OFDxqyT1XEUIM0joEBnH1oFpfgAqTQU
X-Received: by 2002:a05:600c:5249:b0:4bc:287e:65fc with SMTP id 5b1f17b1804b1-4bc287e6678mr38014355e9.27.1796988224983;
        Fri, 11 Dec 2026 03:23:44 -0800 (PST)
X-Received: by 2002:a05:600c:5249:b0:4bc:287e:65fc with SMTP id 5b1f17b1804b1-4bc287e6678mr38013845e9.27.1796988224537;
        Fri, 11 Dec 2026 03:23:44 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cad9sm4583797f8f.38.2026.12.11.03.23.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:23:44 -0800 (PST)
Message-ID: <8f2f00da-fe00-472c-8320-3a794e96be92@redhat.com>
Date: Fri, 11 Dec 2026 12:23:43 +0100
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
Subject: Re: [GIT PULL] bluetooth-next 2026-12-09
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, davem@davemloft.net,
 kuba@kernel.org
Cc: linux-bluetooth@vger.kernel.org, netdev@vger.kernel.org
References: <20261209172216.3169356-1-luiz.dentz@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261209172216.3169356-1-luiz.dentz@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 18:22, Luiz Augusto von Dentz wrote:
> The following changes since commit 77bc0f253ff9fe1656f6e0fe9e9f5d3da91faf60:
> 
>    Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference (2026-11-24 11:54:40 -0500)
> 
> are available in the Git repository at:
> 
>    git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git tags/for-net-next-2026-12-09
> 
> for you to fetch changes up to 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845:
> 
>    Bluetooth: L2CAP: Keep credits from completing security upgrades (2026-12-09 12:11:10 -0500)
> 
> ----------------------------------------------------------------
This conflicts WRT the current net-next; my resolution would be as follow
Could you please double check it?

Thanks!

Paolo
---
diff --cc drivers/bluetooth/hci_qca.c
index 158f294c1890,f695fe3c70e7..492db07b967b
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@@ -2436,9 -2500,9 +2500,9 @@@ static int qca_serdev_probe(struct serd
   	struct hci_dev *hdev;
   	const struct qca_device_data *data;
   	int err;
- 	bool power_ctrl_enabled = true;
+ 	bool bt_en_available = true;

  -	qcadev = devm_kzalloc(&serdev->dev, sizeof(*qcadev), GFP_KERNEL);
  +	qcadev = devm_kzalloc_obj(&serdev->dev, *qcadev);
   	if (!qcadev)
   		return -ENOMEM;
