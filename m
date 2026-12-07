Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638202;
	b=4whX7T/aOgUEC6zv1BeXJHX59eQGQy6KHkHxXYmQ488yj0mpBTyLlz8OIO82Mmh9bDy3
	 +ZCghOlNzGN1HsGqD8tlEJUiUhbGOAqtwqkJgf5nkdyfEBRPNUzD5VgbFtPsj9CXKtC5c
	 lHpLr+PS0WdIGqCHdvj4K8VS0aL7ZZuT3hbloYjQL8ju5uZXl5tMagwj0Y4kfMJ8LJIHn
	 9gIE/YrdpDYoJ463nFQryEopG+wbKra37dL2CaWmXDP08W9L5TF8xpXANSJs2PI5T7WxD
	 06a18uSsYgmGDpag9T4rDW1qVnMzhA7H4IOLDRAFUxdN6x7VUKw1YIwutrV7XcsEcOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638202;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xR45nkaseKIEF3ZCdBYHwnKBYrVWyrb4Hx1n3TtgMUw=;
	b=fcxoadQQ2Y4WbCkim8iQkSlg5gPXHrC6v5VyAtAYlFwk4S2pi7RrPmcqvojU68UEyhku
	 vXRHtjO5bSDMCfSGa4+A3m1Dudp8c7NTAB0tPmAgvE5+gtrAAWtvAlwTxrK7Uwm31VtJ0
	 ChFWJcqG4AJyvLZlj0XpZa5yTzIx0+Gfn0T+m4rkpngAHxV6aEU3AK4KWG2omX7zN+Lm6
	 Ptps2gIu6PG5lnqiuM2nv63E913WZLVbB1NJq0cH6b1bBvUqmkGeJ5/g7MIa8uPtkFkDp
	 MtzQxrRwhfM5wbw/sCAr4u2PljRQg5WSi8x66Azmv1ds9Gjqjr1h8cvyOVTA+rMxZyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i4n4UQKp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="XytL9/po";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16817606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16817606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i4n4UQKp;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XytL9/po
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796638200;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xR45nkaseKIEF3ZCdBYHwnKBYrVWyrb4Hx1n3TtgMUw=;
	b=i4n4UQKp12Kveoa7ed9qtEWVfg/q/UzUUpFC2F4orXECdkMQIy45CHVYu//x2aTey1xwYo
	+aY7vtzlEPRN+S8xll17KvzWvZLP6wUM5AvcTllfE85roMY7izNU3sXfKKcTPLHWEW/HW8
	D32EhmG8ikaAqPbw6Ag224OuKqBNeRk=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-356-cKRDCtueP7Ov-EyLkLObxA-1; Mon, 7 Dec 2026 10:09:58 +0000
X-MC-Unique: cKRDCtueP7Ov-EyLkLObxA-1
X-Mimecast-MFC-AGG-ID: cKRDCtueP7Ov-EyLkLObxA_1796638197
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-492b5408dedso1796561f8f.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 02:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796638197; x=1797242997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xR45nkaseKIEF3ZCdBYHwnKBYrVWyrb4Hx1n3TtgMUw=;
        b=XytL9/popFz/mqdsr3fuefZcSEmCKk4bNsSjS5YoDkZxkElbxESipKhvy6RhFdU6qw
         WijGRpBEetmSDbl2nS7hhFwSKcEUX3ZLvSBpHdWkCUdJ5kHglyIYo/ktUEp0aHz1vp04
         zWUDURodKMYBcy6r8m0nD4XWSGAgPAamZBF+xGa127lL/0f5++bXi+kcGVIy9pdGm2xL
         K6MLntqPP6ocNcYV1mOiXrXx9esVNUbxbTrBOL/066xNIQ9F02O8aySHQVIRUiVi8Bdl
         e9qP13Aii21iu+sS87LgfM2Uk3cUKh1STaeJumAqYFIZdeHd5GzwDzI07LT4Jyqf/c1M
         mscg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638197; x=1797242997;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xR45nkaseKIEF3ZCdBYHwnKBYrVWyrb4Hx1n3TtgMUw=;
        b=q3j6nGvVqQkYhM2bwGcw7piaKgeBchtj47YyufQQvmZWnkfjA7cLeATskRLw6JZnLT
         fRPOBhq263MGk8CVxpdT8Hu8+qUZwBjuHfYWo0kzRPC19O9fwHj8wAAWJYGtt13EtSl1
         MsM0jNIaUrWrkKoH0oSbx75kLZTHLhXPwZHVHkGmsq0+8CpvLOF/rRd+9y2ltSATykX2
         J6RlvmH04BQ6hlqeILxKM2wvvXqRlxIye79Dahg0TZcC90psvOrSdcZy92qHlKlBdfac
         tSsZ/gV2JwAj/AMlNAbVrWxW5tYIhs61WZKN7wC3EhaRBF2IhPbOgA2X1NUFwJx3FAiw
         YhoA==
X-Forwarded-Encrypted: i=1; AL+hErGREtNn/C5NSMyCRXljgBdZ7s9Zb/bNkOt7YvD52zX7Qh0MQYtTBojoIsn0KDZGnunSu7a4j6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDKBi9ZYtYZ2bk9w90lBbNcmsTQSQDA0M+1woq4IMRr8hoVUDW
	Up+1bLtr8cZTZvfyi8OK3R/JlWac1z0v654vLH+yXoquehLn2g3aeKyLFQTSMFgOIl6qWNl/m6t
	pDNijqVIK1uWGNTr8Xi/p9bKbDxZZ/6qZIFLm2gV9RDzQ60xfI5AmkB61aQ==
X-Gm-Gg: AZFdTZc88ZQp9dZotADkmzrJFuEnpEP+WZNVcNW658Pq0VYl1rrxaPqlunncPhC1f+r
	YejtDdiW1WExGvXl0UbfiflnwSknwjNBSEByNsTmE1yZ431EhUMTIWLX3bQK6Hsg01Yw2Z2v6kz
	9TClZXX/4qgRhAFyI1rQfjpP3NalOBtErzovNRIl5Lns/n6jJadsSlXlguZMH2/6shqPEjeSiL7
	FS1mlGnaQ0e28PXPH9rh0fU8ETr6PauSuneXj5JN6X19CZunIFlS/6OdzXrO0j11zy4DfIaIWfQ
	DTULVMGs2XQcKL4d759MKE71px5H54QBm7fguZx8S/VFKYQh2Ppw6ey7ZrTS49KHvWnezsYv5aE
	P8q5dfqtSg+4F8rauDXkdHExWf0vj37g8UC5BZwJ5/Xi8ZY5LNas/EmsZ81k+5FSXUqKscTqC/1
	Z5hYu2zLwH7DtqKzRy0PNZlastWOi2zd50ImteIPLPKE8=
X-Received: by 2002:a5d:5e08:0:b0:4a9:760f:183a with SMTP id ffacd0b85a97d-4d1eb0303a9mr19858330f8f.32.1796638197563;
        Mon, 07 Dec 2026 02:09:57 -0800 (PST)
X-Received: by 2002:a5d:5e08:0:b0:4a9:760f:183a with SMTP id ffacd0b85a97d-4d1eb0303a9mr19858282f8f.32.1796638197140;
        Mon, 07 Dec 2026 02:09:57 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm23022657f8f.24.2026.12.07.02.09.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:09:56 -0800 (PST)
Message-ID: <2b90e066-68aa-4cbd-8b25-60f3d426e2ae@redhat.com>
Date: Mon, 7 Dec 2026 11:09:55 +0100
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
Subject: Re: [PATCH net v2 2/3] ice: remove redundant cross-timestamp PTP
 command
To: Tony Nguyen <anthony.l.nguyen@intel.com>, davem@davemloft.net,
 kuba@kernel.org, edumazet@kernel.org, andrew+netdev@lunn.ch,
 netdev@vger.kernel.org
Cc: Grzegorz Nitka <grzegorz.nitka@intel.com>, przemyslaw.kitszel@intel.com,
 maciej.machnikowski@intel.com, jacob.e.keller@intel.com,
 richardcochran@gmail.com, Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Milena Olech <milena.olech@intel.com>, Simon Horman <horms@kernel.org>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Ayush Singh <ayush1x.singh@intel.com>
References: <20261201005258.1323948-1-anthony.l.nguyen@intel.com>
 <20261201005258.1323948-3-anthony.l.nguyen@intel.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261201005258.1323948-3-anthony.l.nguyen@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 01:52, Tony Nguyen wrote:
> From: Grzegorz Nitka <grzegorz.nitka@intel.com>
> 
> The cross-timestamp capture path programs GLTSYN_CMD with READ_TIME before
> starting the ART/device capture and clears it with NOP afterwards.
> 
> Since GLTSYN_CMD is shared with other PTP operations, concurrent executions
> will race and cause desync across PHY timers causing PHY timestamps to be
> incorrect and resulting in faulty PTP behavior. Remove the redundant source
> command programming instead of adding another guard around it.
> 
> This was found on an early pre-production stepping of a device, and it was
> assumed that it would be required for all E823 devices. We discovered that
> this isn't actually required on E823 production devices as originally
> believed. The only device SKUs that actually require this are
> pre-production and have device IDs which aren't supported by the driver.
> We tested this across a wide array of E823 silicon steppings.
> 
> Testing hints:
> Verify crosstimestamp path, for example with phc2sys tool, on
> E822/E823/E825/E830 devices. Please note that the phc2sys tool performs
> cross-timestamping by default when supported by the hardware. This can
> be observed when the reported delay is 0, indicating that the system
> time and PHC time were latched simultaneously.
> 
> Fixes: 88c360e49f51 ("ice: Support cross-timestamping for E823 devices")
> Signed-off-by: Grzegorz Nitka <grzegorz.nitka@intel.com>
> Reviewed-by: Sergey Temerkhanov <sergey.temerkhanov@intel.com>
> Reviewed-by: Milena Olech <milena.olech@intel.com>
> Reviewed-by: Simon Horman <horms@kernel.org>
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
> Tested-by: Ayush Singh <ayush1x.singh@intel.com> (A Contingent worker at Intel)
> Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
FYI: at this point of the cycle, this is borderline material for 'net'.
Things broken from day-1 could/should target net-next, unless critical.

Please consider the above for future submissions.

/P
