Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004140;
	b=XMGhu6fu2W0cxlJm12c3thMyZtEFTOpkKxP4CZtlziSaivDE/+40J69rR6M6XkTpyw6L
	 zfIdMTbs4mpyj+FtDXHkf6BXM3eZFG1sbMCTDlu7YBT7RwgnvLvetGfWlDTaNb/vX/U8p
	 QBlWxnhGJgczvdbuifgDbBo2tli9zN+umLspvHaajELrxQjTMUiO2khZ0YSZRoM+Tri1k
	 0p4y5W8tVTsEkOzA0GJk3D61UAoWXeFLtv8jKmMAHrXPspPXV+S8DaDqxxsGpTuxoDSdu
	 7VTC2HnVnuZN4vGZKZIZInUmrkWdrJXQUkHBJ28nQsekTgB8zOOBQx6pwhR5SWni/lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004140;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+ZmxmE0vv80xRqm3FZqEft7+Pm57cAg3nqh/euA/ios=;
	b=tdOBJu0OfzI3CU3LI4DFk2dQnzdeljzF1R+LAED6KnHiKgf351etLvG6rr9Mty402kgl
	 yPVOOrQxFngiO0WIBTtxQOHD4VT9311aw0aEK5ktSrrQMblzy827Tm/9cgZYFVm7oGj7B
	 7nyVHmJtLjH9yXRqM4wlt+FkDZr/SF88w+I99J3WntrdhqpjKDucEsENh6lBakPR3V2t3
	 4Z++xVgYLr0YMS3GoE0UsUekfcjSaji5T3fDlXqEDT/QfMoAZxu2iWNIZBwdYYrw0SB7j
	 Lw8jURc+RK5TCsash4Dt8EkvVeSHeGLJ1Kn3mCW1mYVG0ZBIyLi4i2JUd4U79F00S/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Oe9r7yDn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eIvtwPSD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD57E606A329
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD57E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Oe9r7yDn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eIvtwPSD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797004138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+ZmxmE0vv80xRqm3FZqEft7+Pm57cAg3nqh/euA/ios=;
	b=Oe9r7yDnRx803s8NvrmCWG7ypzNe6mwcB6qgoUxtx+qe2vkGs9yzmDFO7GIQjo/1r60T8+
	aGRDPS9KdJQ1AXVgFIDYQA5bWXU4+v9zvy1JxHwTi67Mc4hmHEfcuFaVlEzENbzDLv/CM6
	Ix5QFRoR4jgTE5+57Fbn/8NWyLPbYj8=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-696-lf3YhZiQP2Os_W8LOiYnmQ-1; Fri, 11 Dec 2026 15:48:56 +0000
X-MC-Unique: lf3YhZiQP2Os_W8LOiYnmQ-1
X-Mimecast-MFC-AGG-ID: lf3YhZiQP2Os_W8LOiYnmQ_1797004135
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc23a9d3ddso9142735e9.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797004135; x=1797608935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZmxmE0vv80xRqm3FZqEft7+Pm57cAg3nqh/euA/ios=;
        b=eIvtwPSDE6CaqlZUz3tqV5GKaOYFPVi2XEYw597p7yCgU8M63w3eq11cH7opgDlLf0
         XoshmlFVWk4D+mnxzcqXl9PtlS81HEDpuMh2YUeiYvu2FeWxUdMedyYae4RI5/njqZEe
         dr1tScnaqT/s4zBkcjm/oZzktkDTyIRQ2kgJ3WdKNpDyllkYh1vwj8jJTHztkUd1zQXg
         Qf9v9i1YUhn4ZgetBoLBCP04m3uvAVxHLamttZdndZBFXGAwFpyMAn5nsOIfKqTTCQ6U
         jguqiGGu5s0TjuU4XwRg+fiWAene0xxTHLArS8f7vgzzCx/hPdvu3xrnu1S0LXWrrRT1
         HOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004135; x=1797608935;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZmxmE0vv80xRqm3FZqEft7+Pm57cAg3nqh/euA/ios=;
        b=Yy03HOttJdPMsF6pkVfX6RTK8UB1KfybTJvMTcfu8a2S8Fz/mEjtTsxM3BLQc/iXRJ
         eoxwhEGBx3gkz8jEjKNT/2Jxrnf9xHhxRn3sdtNO/7GUqD8srctFxWjLZixyUpHoyEl1
         kt+avDFXfEHOngDvQ0kRFohbYEn1qxP42QnSyj44PXWKvpq/6O6MPwWRRWvbLUc5amNf
         cr9dplyOYgZzgTiqIo6dOcQ5hY4lCtz/t5zL6foWMzdzqzfJ+NZj4x1buMvzw8BfHLJY
         ynF7WntJHqIdenKI1qEgY9DPLtT/1lABtGNQbpZ46gCz0Wll567sj5kpFZvmqw2dg2B4
         0jBA==
X-Forwarded-Encrypted: i=1; AL+hErHsqcntVJxVMnGbfll8cxcqoa4Dsq5E4iUPjknzZ8CMcFg5/u5p05t1YebBdemBs9x4hh0qbq0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vdGD/2VqoTm5sAVJwNh7oRXpSf/p8bqtKRPHjauCQwVA1n36z
	bk1Ck66dCWkSSE+IFVu31tWyyhIjUZ8Uk6h/M+XMSEnr6WzdW90QrCNqyH/C64ZYDNMfhhnBCx8
	kOZV0bptSbMgtug4vAtF8d6Yy6Vfw+kVRPU7VsYCb4aLHYsr7qXr0g88u5A==
X-Gm-Gg: AZFdTZfSWeC3RtsQQLC6sRKzFBSjQ7v3vB9j5eSH6BB8NRt9Cvvb8nNnPPUJ8UXt8iK
	vZlgk3airtMWh5aaWXrYEnQmrl7qwN4yWZtGj97v+N0EX+mMdR8vU84y971vmGqpWcEz4qJ7aqr
	cPpNwmxLQ68hvTyul9bm+B6OzWoPDWTxd9in/r0a4yFYY8KA3SYKz32g5gCH+weae9hYXtJUCzB
	3GJ5ZKHBeMif0Di50Kvk2rvOxXcke+/UdGLRS36wWsofSZaM1gh9NpQwUwovGEPUazZ1GEA4z2F
	NVIGP3tuMD0Z+NFpDECCMT4X3y237zZXUcnj8rmiuX9mkTOwCjze7fVzT24+BOqHmZf0P7DyWsx
	zefIHOjkqBLOS60UcxuIni5qqaKlTHNcxGqVl2rt8woWwECo/6QqUOphZKvEkNxJ6qivuYqzTil
	BUQp4Pw88kbOTcynvm0XX1nVGMVFiWMI8KkkuD0sn80jXV
X-Received: by 2002:a05:600d:1b:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc279f8277mr54720305e9.5.1797004134831;
        Fri, 11 Dec 2026 07:48:54 -0800 (PST)
X-Received: by 2002:a05:600d:1b:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc279f8277mr54719905e9.5.1797004134493;
        Fri, 11 Dec 2026 07:48:54 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm47785685e9.14.2026.12.11.07.48.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:48:54 -0800 (PST)
Message-ID: <22162415-b6c9-4181-b940-65b96f8c4e49@redhat.com>
Date: Fri, 11 Dec 2026 16:48:53 +0100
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
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org,
 netdev@vger.kernel.org
References: <20261209172216.3169356-1-luiz.dentz@gmail.com>
 <8f2f00da-fe00-472c-8320-3a794e96be92@redhat.com>
 <CABBYNZLDZiNu0mmYgwhKVPDTo7zz4ULO=5uRUQLh8tsCyGaq5Q@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CABBYNZLDZiNu0mmYgwhKVPDTo7zz4ULO=5uRUQLh8tsCyGaq5Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 16:14, Luiz Augusto von Dentz wrote:
> Hi Paolo,
> 
> On Fri, Dec 11, 2026 at 6:23 AM Paolo Abeni <pabeni@redhat.com> wrote:
>>
>> On 12/9/26 18:22, Luiz Augusto von Dentz wrote:
>>> The following changes since commit 77bc0f253ff9fe1656f6e0fe9e9f5d3da91faf60:
>>>
>>>     Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference (2026-11-24 11:54:40 -0500)
>>>
>>> are available in the Git repository at:
>>>
>>>     git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git tags/for-net-next-2026-12-09
>>>
>>> for you to fetch changes up to 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845:
>>>
>>>     Bluetooth: L2CAP: Keep credits from completing security upgrades (2026-12-09 12:11:10 -0500)
>>>
>>> ----------------------------------------------------------------
>> This conflicts WRT the current net-next; my resolution would be as follow
>> Could you please double check it?
>>
>> Thanks!
>>
>> Paolo
>> ---
>> diff --cc drivers/bluetooth/hci_qca.c
>> index 158f294c1890,f695fe3c70e7..492db07b967b
>> --- a/drivers/bluetooth/hci_qca.c
>> +++ b/drivers/bluetooth/hci_qca.c
>> @@@ -2436,9 -2500,9 +2500,9 @@@ static int qca_serdev_probe(struct serd
>>          struct hci_dev *hdev;
>>          const struct qca_device_data *data;
>>          int err;
>> -       bool power_ctrl_enabled = true;
>> +       bool bt_en_available = true;
>>
>>    -     qcadev = devm_kzalloc(&serdev->dev, sizeof(*qcadev), GFP_KERNEL);
>>    +     qcadev = devm_kzalloc_obj(&serdev->dev, *qcadev);
>>          if (!qcadev)
>>                  return -ENOMEM;
> 
> Hmm, I don't have this change in either the bluetooth-next or
> bluetooth branches. Did something land on net-next directly? 

Recently, only the PR from you.

> Anyway the changes above looks correct, we do have bt_en_available and
> power_ctrl_enabled has been removed, it is the devm_kzalloc_obj that
> seems to be new.
That change comes from:

commit 4dd10fbbeb9c33709edc89916e19c03c780a0751
Author: Kees Cook <kees+treewide@kernel.org>
Date:   Wed Oct 28 23:16:33 2026 -0700

     treewide: Convert devm_kmalloc() family to the devm_kmalloc_obj() family

Possibly your bluetooth-next base is a bit old?

In any case thanks for double checking, I'll use the above conflict
resolution.

/P
