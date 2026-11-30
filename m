Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059698;
	b=iso/JcGLTyuknW5Cq5cDATf84+eQXyrx7DILZNVTHVJAMWgsCz8q9omIbAewS5/eDb/L
	 TGX60GAd52QBkbppn72W0vmRFR2GmjztlIiGO1D+HroVFUaio9NIEKUMzfRXrJcOtHQTK
	 z0jkqWRIwQRyj1cmCG8/HEmFQIj7m+XSiVOXKeYpRaQtu9bvp3dNO3s7QZ2jZysg1icbA
	 bJ2PPsb7PED39MwziGQP7SMeRdbbvIj2F79FPyDBWbYjsNUg/O7cxh0HK9fZIDo2vcIP+
	 1g7+olylc9LAlbStc3QFolTtl2iL7PmcB659cAY5FO1IFvi0c9qPJxJRjjXyTiL84CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059698;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
	b=xU0/LTThDO+mRpvPlRzavut4DGOR/w6gz+6kE0y7sav7SU310F9/xTNeK0QqLzEdAWjm
	 6mpnK6blYrxFP8+G/pPWtEfnl3JV1XrB/yejQ+tRXNLSAV8tP/szL+5qgJfzMIuLSS7TN
	 4DMFuQaIoyn5PzWQpCiflyQUr32QNxxcUkQDwyprobrsiehkReYGKfINRlxN9YuaICTdH
	 9IGyhGXsyhjZWQn4xV9kZpl4IDFkpg8Y55bPLQNZDZ5qdcsQ7pZJvStropIfgQUZbmF7w
	 h1D58htzVNKcOcuwNoE6rmFPFeIerA3eCkBgDvO2amYvVl0QBIZCsTsHhTEUpqu2wSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NjOGgWsy;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mtdotyf3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C31606A32C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C31606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NjOGgWsy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mtdotyf3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796059696;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
	b=NjOGgWsy3FDLgVpxnu4mwB64yqXpQQi5GXZb8G66/KCndvPYC40W+FFcthcNZU9tF7J6rd
	EDoFJCXjxm/3b1FsXL+wSQ+GLq/CQpk3Gk8/B6F8uGI+Fw2IOj3DdhV6bbMb927mOMKClg
	gnivjPk2goT3FrseKfgSu+0HxvnBj5k=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-59-OfyXA88QNXWrQ6AJqUzldw-1; Mon, 30 Nov 2026 17:28:14 +0000
X-MC-Unique: OfyXA88QNXWrQ6AJqUzldw-1
X-Mimecast-MFC-AGG-ID: OfyXA88QNXWrQ6AJqUzldw_1796059694
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so66936145e9.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796059693; x=1796664493; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
        b=mtdotyf3Kyf/y3U3M+dBrSXozoMsyT2CjdS4iWz/jNMHTULvG096IvfxFjipYMckn2
         9gtUtDd1JlTRVkIyegampkTc5mHYIofk9vYigA/ikkkdJEbzGBmgvPiiaqPcJ4yD/aTO
         1zvTXoJjrcYRA08Xtggtx1nGn0MGxs8Nox1LKPuSnhzIKSQsQzbPFUl019nVoNhoXPt3
         SfJjD9H4MXoVTp1Zgwcw8tOe7hfXQHLB8/9KDB7vFT79kovZ20WnkUm2fXYUPjyUbEHK
         bCyqy634KMrxYrm4a0dSPp0p7redsFysSUPJHBCWHBhOsupyai22g6qbIHwyr/qUo/PL
         VSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059693; x=1796664493;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
        b=T0GxiOVFP2f4q+nXuZ0FUFdhXJlJnVtArRM3fpVn0s9/wMnuyDKlCHOsYT8F1mkO7p
         XF7Ui+1cZEqcKHpT3B91um4vAD4RCeGoP+EZjeUaZ+RvXrYTLu0I1KVf4Oq4waNRZA/G
         e83NG+s62+oms9pZ4bDJ+0cPPK263nAFCsfHTAHNwXAcTvvs0IUBtJV9fdpg8o1kgjz6
         idv8YV3TGdsW3nh7kaeBQ9jDntV+NMvrEnyyGauzom76fLsSpkoVh+RSxTnK+/ZEYElb
         41iSWY+28tpJyhy2dVH1wxUaA0YitzpbN5c4MoZncslFan2fMevJlUzT+iwVzM2GQjFa
         cEoA==
X-Forwarded-Encrypted: i=1; AL+hErFNi/5n0qpCkmspyvYZKDo+P+nrPPr+4wYsdgZdDUUDd7L42rhnqiviY2iGX27ku0k9luv7qd8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+se0dmWIS0clHGfVjsDWBO86gnwoUNx7hmqm4KmLjgWNdvRBcc
	d9eGGobaGBPZMwIGbs8g8jpVDGA/QNFcqhOa2axBVp3L+45hpkptEPOWa31C34Rxs+CIpkPLueE
	oUkdKHa/BHWslnrMUZQ4VOfm/nRxoyx12NGKzmLezNERbO8L6+/QK3tujUw==
X-Gm-Gg: AZFdTZfxD69hxMmiKJKlThVEaK0i52HhCpS+2vT8S01TNSDLi9T5JE6xIV8qpVpXxTc
	002LSdjrZOLdRF1N6TIeC1uuc4/nbvqrKILbqUm57opjSGh8lgsXpFz1mbqDeDxwzY+S9LF1otO
	55ZJh/0KajenHc1rMMPRsSO62Jr+YfvEkx9QuLmYge1RwuzDTrzhNyG9Nht/IImXfHVBSb9YduE
	UWWfo1MgmMZnDR/xPwVkNize+cCUnSjIlR53atkSmr0XsWTl+qq4LThKa3wZHATuzhX/wwTNIOq
	aNEecP7QuE1N7BqLOTiubZBz8C7bAm5FeYS89P6rRL8ffgDgXG2o5DnSTz6NIhzE1G1i6Dgtiy3
	oBoRx6cwwzgQvS+oDHNabfIHrbetL/X+k31ZYZGz3SRRcoSL9JJjw1BEIeOddbXMLwwWVdDuWCb
	h/gbV6fskoEh8oPNO95Eom1OzlK3t/F4X+k6XH6pjxsJNT
X-Received: by 2002:a05:600c:1d09:b0:4bb:6b59:aac3 with SMTP id 5b1f17b1804b1-4bb88816050mr720575645e9.29.1796059693475;
        Mon, 30 Nov 2026 09:28:13 -0800 (PST)
X-Received: by 2002:a05:600c:1d09:b0:4bb:6b59:aac3 with SMTP id 5b1f17b1804b1-4bb88816050mr720574685e9.29.1796059692963;
        Mon, 30 Nov 2026 09:28:12 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2052c8sm66447421f8f.41.2026.11.30.09.28.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:28:12 -0800 (PST)
Message-ID: <73a9742e-1f4f-4ede-a389-eb1601525927@redhat.com>
Date: Mon, 30 Nov 2026 18:28:11 +0100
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
Subject: Re: [PATCH net] net/smc: fix sock reference leak on abort_work cancel
To: netdev-bot+sinfo@kernel.org, Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, hidayath@linux.ibm.com, pasic@linux.ibm.com,
 horms@kernel.org, tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
 netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org
References: <20261124073602.2341904-1-mjambigi@linux.ibm.com>
 <179550622759.3294.11500155506194750683@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179550622759.3294.11500155506194750683@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 08:43, netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
You need to answer here: this patch could be net-next material depending
on your answer. Lacking that we will opt for the most conservative
assumption (net-next).

/P
