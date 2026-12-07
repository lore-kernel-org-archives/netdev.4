Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655670;
	b=xVFt3qmwO9FdgNWukE7mbgaMADwX5ujwg5igsRdiV+NsJLjiMCEu318hVkVWH6E1wH22
	 5WBJO3yRjZc+GIePaZy60msEbw5v2BChyY2IS6Fca7V69v7OLLaB1F3ETOaNQwbG6PJm+
	 g4emubfUymDDcEkjQ2u3YsnSXvfftuG/Go5a9V2kJkrN6xaJbUc2d6HCeKai63e61fVfU
	 Pd6fFgI91br3F0dDvCAU/4zCAbpuyXLRjEmiOvZsJabmEPIU4gla3jXk48Rkd1BCF5Jg8
	 orTzs0zPG9BEbwzwi0kH0gKr0v5RoBQmH4rCqay23B7VnzwxTxxe9Ue5Ql/my9Vz9ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=BIPdQaDuRir83ffME3pbsM8WEluPJrq666/hcOPeV9w=;
	b=Ag5sNivZDM6Dj9yK3i/ftiXrOa+x6TQe6ikMNARnnDue8CkGB1FEG90EJXtXtXtSM6ng
	 YjbP8ewX7K7YHthhLWtLFikXAzCyK4jcxOBAatf1dpJmmXj+G+xF08FMF1AgClTQoAaNA
	 o64CPHJyHIUxkUal3J6Hq7sh3U8JZ8akUbvuHCj8Z8gxjlI4A4MArObBcZP3+5Jp0WOSZ
	 x4L49xnaVsAdHxVQdrk0meTFzmwF6m4rGPCaeguAc6LuOtEFplKaqxAPkcKUHWX7s4fyA
	 ToaZINjWmlE8pudxJtVC8JE+L6EjfTJbXGZiNv6moYFIzYklTR9wcLpXdYBIDfQa9TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8uPmzwA;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79B6606A68B
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 15:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79B6606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8uPmzwA
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0414c1062so20315415ad.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 07:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655669; x=1797260469; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BIPdQaDuRir83ffME3pbsM8WEluPJrq666/hcOPeV9w=;
        b=k8uPmzwArSXEvxzOh8KVxoePrR2XMEKnKBMTAV4F/ZOVQ5izo0KfQauCgBBd1gxSdE
         ZoUhW7mz6OWn/tpEfFkxj35BmxkxtnWn/x+FffTj+L7DTddXgjBg3WELtVp8uW/YEcwu
         zsm9t3Mn4Y2y218mzNGsq+LfFUBE43lhS7Y+QHdUQv+69Rh/x2IAHJPtUEmSJnr68ztc
         AzJ34yC9+8aAsfiaaZsdTqPf1jz7Rz95uep4HpC017U83469tCGGQ6qwWSzNGGSZdjz+
         V0wVl8/ZF+n3CYq1oWTdQb9vNfDcScASrYtql1S2u+V7+O9fNCBumgoXpFEOTYTS9eCU
         kLEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655669; x=1797260469;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIPdQaDuRir83ffME3pbsM8WEluPJrq666/hcOPeV9w=;
        b=K3O0AlIEBThK2Kjr/bW8Ccw1Koe5I4n2DaRF0aZL53OrtNli17cseYQ0ynqxn4gS4+
         4e3OxviuMDbpif8/p+WK6uGbmEJJTkkLVMnJjPtH0E3VzmSPohzU8SzkwliiD1pFcXIL
         ASAF3kytxGRShq4z9laJXQXPawlgN3vBXjukESQMlBn1HA/HO8CAIMtWgRbccQeOkZMx
         rNrwnUU+zU+SnTGD5sTCNZBAjiAlVgQY7WIw02Lk2r7e9FC7xot7ReYCkF20RHveNMNh
         CYFaRVkXF77+MTC4g2UKZYQmM7MizkC64Bl68EGwucT4gdjMubsyB/0WEZtv2bTlTWxA
         2OkQ==
X-Forwarded-Encrypted: i=1; AL+hErGQ0FJ7AokUjv/7hm9ZZ7IpowNHIxn3w0WGCoVLCRu62LoVtVfDWykUw96oAw7D6aE+tdEvkdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm2Y5/KrTC93WC7un80Eqy5upPwDBQa8y5sIl48CZ6uqwxJyAx
	oe4bXg7t9tUE/oVl0X2CI6QFy8S63//TGD1kcu8+qGNlbECJTuRetuzt
X-Gm-Gg: AZFdTZeItOsQKpJd/L20SY+f6dxTQfL2u4jBqHo9WZHeJ3BI2pRJXfbzd+jOSNU0Xad
	9f8usp5E1axzrd41RSCkTpNE67CF1+JVqvW5uKn0t7RhG6zvcJbA9i3KBt2AKDzz7WSpVTB3eZz
	SY3x0OpBeS2Y6L0gpXw4cvJjaJ9VNCXs9SA9XRGQAnl3+CrTHy1qcZvTXzTuXHd+KtLXf5+gAg+
	c5KoY4t8ZpgCMXkfh+VWYgtCXSpFVbrx70dzlJxmpfpMBL48epTcm8F4AfBFATQx7A93k9Juy0h
	7ypfpjx0UiDCNUUpn3MRqGLHNz64VS+6lYofNrf3TriTjnFhx4XxWmVg/g8Af5OkfluuK3HOu3H
	A5/gQuNy+eAXHKDoSEhyRqbyF1ZtOJB2bRL4yq//iQj3B6vOZZqFAYnznfD9U5D3hCCtnzRBRGU
	sljMwlBMccVEbC3yIRTpv+KyrnmFIsymEKQ8tOJeiGiuGb5sDlZ4DYhalNXsCygpQnamrAtNhso
	bUgd8nWIinuGTEgkxWx1culw0mlSK2pSrRGI9eGqZBufeq3usydjhFnorQIjQre217/ivfuFUkS
	SoxbYF/Tx8qRWs+9jhJQgTczKiZauFi4iWy3W7Os7b1UwZAhzl12x3i6BemQIblBrj9pyB+SP4X
	hKW9Zy8AKtVhw2p5KGBVH5KAjfQwp8aVfD4X6sQ==
X-Received: by 2002:a17:902:dacd:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f1ba0099e3mr99628125ad.1.1796655668757;
        Mon, 07 Dec 2026 07:01:08 -0800 (PST)
Received: from [127.0.0.1] ([140.232.64.6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963436sm51591895ad.64.2026.12.07.07.01.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:01:08 -0800 (PST)
From: yusuhao <ryusoohow@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 David Thompson <davthompson@nvidia.com>, Liming Sun <limings@nvidia.com>,
 Asmaa Mnebhi <asmaa@nvidia.com>, netdev@vger.kernel.org,
 yusuhao <2025461029@korea.edu>
Subject: Re: [PATCH net] mlxbf_gige: propagate IRQ lookup errors
Date: Mon, 07 Dec 2026 15:01:05 +0000
Message-ID: <179665566585.123156.15567337371020106392@gmail.com>
In-Reply-To: <179647011113.3305.10862548344262855692@kernel.org>
References: <179646975038.118578.13289418743188183076@gmail.com>
 <179647011113.3305.10862548344262855692@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Build-tested only (W=1); not tested on real hardware.
