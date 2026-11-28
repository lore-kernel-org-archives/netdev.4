Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795873228;
	b=QvNdI/IqWMVHL6SDgPUgvw/OFxKGTAmumlOVDjW55xxVRRN7070w5CAkILhF9XP+IemH
	 7USat5ZSDXVDtHzubu5pP/9ARSuXLYRdPRC+rhIrCepHOwRn0c5UlD49TA4RTv0tHocMx
	 E4JL5GbMdQMo8DhxZXUwuqqpAExNAlmVKQmGtg/cRvTeoI+iHVpi4cSV/54GS79N5cDiH
	 va7VPpJb2niLpVJ1l59kynYOJABFZxVGYLilfCPN8yYxCZ2pIAzpwYq5OgNsPHEIgbwxN
	 Fz7YnEsy2VP6eF8Uyq5lAA8xy5BP1UWDk2IWaIj2+/3wZLetPNiSPpNamliDSs00+PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795873228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QyFV4pisqndkw4NPxkRB4pgaLfPMNmkrYfYabK5Jawo=;
	b=XBzDS5MIsZcMOM/EA2fQcU+EAiM4o75RpXuEnPjH9oTMCyCiJkpaqDGMmFwTtN/5utAh
	 NsYGIZAUSUVbP2BGBzY0Cr1mzHHOhWGzTJR4HHFTnW3jbTyPlObgXQ8w30Y+qTukWIoBs
	 uSaryV2rm8KVvo1OXeZLIj+sZFHXo1l5Mtlk6ntbkLXxLAjvlzA4m/QEncSuT4A/VGy24
	 MzVCajqnlbIRjmffuhuPGodEDU8pRU/tDKX0km/4B7rGdGDs/eShD2NoBpVLhrumu1YO6
	 UjtvVR9bjsAkfLbWZNMM/BGIynB33xP/WbjiKqopqueCwCPx4+N14N64FyehABLiGQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyy8BE7T;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19050606A31F
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 13:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19050606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyy8BE7T
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so33225205e9.2
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 05:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795873226; x=1796478026; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QyFV4pisqndkw4NPxkRB4pgaLfPMNmkrYfYabK5Jawo=;
        b=Hyy8BE7ThnPiEgCqVkJoKTCxCsy9TFJLNY9Xbv5dw5e02Rrpqietxr4bgIIee3ira5
         rGlIml89ZGFsNTqero2ajm+P+6KFgWdpvWDgVIFUsHkWV0YSOmP9p5IOi2uSFZzhWhVm
         4nkF3R9OtX/3U/3Ihmmu5ZB/MyM1gM5FkALLdcX3396e+lJnBqGDreoTxX+tG6rBwIS+
         TfZwdzqLM8QkLn++l+YSRlYqIIHk3mE16+ggxqn9QxL9vyuEw5m5IiM6gtjF2c3eNVJo
         LDE53a/PCBf71+FrgEJlYOD5cQ+dDSMbgoMdK+qcEWZC9FXSeY+U4q8+AD4eeWjhEjHK
         oN1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795873226; x=1796478026;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QyFV4pisqndkw4NPxkRB4pgaLfPMNmkrYfYabK5Jawo=;
        b=18CPeD/MRD3LVHC7Jdmk3nafmCzUsaQYVGH47inKqcLjmg5DfAfe7q5hAHH7afSGYc
         skDeGPsBHmej2DhfE8rIJNn4ZnHBJ1aQZV5Abj+oSIjjegs95zplYFevEH2vJUrxkpiL
         cEBB0EhBrFUdjTRpjpBfJptI5ycXqXeg5ldtVH7WwuTpv86hQHrQrUqtJU7V4aAVtOLV
         Xk6046vHy0QNSwObH32pbKLNrFwNZaym2rMpkXe3ofRIyjHaekWg0ZoOJvQz42rzRgvY
         HWLKsGsMk+c3xh9QOgsi5O8i0EEcHXh0Mg4hP/2udQlaBqSHwPLyP7RcDPwh6D5dsnaa
         Y6MQ==
X-Forwarded-Encrypted: i=1; AL+hErEigPEHwoWuXqYM666nU7vB4/UAVjKk43/35ziToFcEbwRZR6rjsiGCbb/0LKQ/FxiiRJjQj1o=@vger.kernel.org
X-Gm-Message-State: APuU4Z84Q+xeuwomjcZu7KPAj3fBM28p9yD311wAvYk+4KCEXbfLCDVA
	B6IT0ozjwunK4FVved/XYh6qAKisQfPgBmLLj0LtIBFZHx8Wzw1Pt/Gk
X-Gm-Gg: AZFdTZdMEWyvG+32fcPUPRI0akDPsHiGkfwMixmSH+oHa4s5cykHYO600tB0A4sAb8U
	aqKXgpi+h1+HZRCNeHpI4Ymcv2rMPJ47IvXrpKdKaACw6gWe5MuBGmYtKXMXEb+l7fA8NlY7RLY
	NlkM3I2D2SAR8gmqJauYOWX7COqWzEgG9NVAJtUcfSbJbnIAmzyPugz5goOjSHstPcC/mjJMXwo
	1UUyBX6kkLdTVQPZVZxtaEXANalOYbVO/COyhxQmp8MdOZJq93fGeH8tJaqWBH6b6vGglJOZ2+T
	PGwzHmR/Saqr32fuve8hBYnhmeZW7mAiL01Rh6Kzw7kFwQm1A5fGwQm+HIPTg9kIdN6+yc+EKkT
	eiXtpGkzPt9IcEnIGCd//UylMtpw1R0SePtJvbAIRt6UrnJrpszY81yORjW2I6ckRFT9tiCIGcB
	KU68RxWF04GyQRD4vScQ45F9Wq4PaTrK6DSX8Joj+Oxv2rBuxAY5JPO+7Od9ygsD3HkOoa8xcV/
	jKrMiNR+VozFBh8SKzfa4dgdVsMB6ogZt8ieGgBrsSJjqyrHHe6c+yljcNdQn3lfEqAPQHPlhPt
	JA999kFu3fbxgf+7v/cO1WvTtnbsLDXHgFPFnXs2ajsIcAtv2kraagJq/XCRsNB++zu1ns+d9PF
	C/SwXabPvjMV1Aq/wjcdRueY3OQuD3SGuymU=
X-Received: by 2002:a05:600c:4e16:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bb88813024mr568205445e9.25.1795873226378;
        Sat, 28 Nov 2026 05:40:26 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1404838525e9.4.2026.11.28.05.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 05:40:25 -0800 (PST)
Date: Sat, 28 Nov 2026 15:40:24 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: intel-wired-lan@lists.osuosl.org, 
	Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH net v5 6/6] igb: only allow runtime PM if the device can
 wake up
Message-ID: <ri6pk2cv4qsc3lyumnpskogyadfhhk2aybgwyvbpdfoetkrbjf@efy5saiqmdzy>
References: <20261124235723.1135808-1-antonio@mandelbit.com>
 <20261124235723.1135808-7-antonio@mandelbit.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <20261124235723.1135808-7-antonio@mandelbit.com>

On 25 Nov 00:57, Antonio Quartulli wrote:
>igb lets the device be runtime suspended even if it can't signal a
>wake-up from D3. Such a device doesn't notice the link coming back, so
>the port stays down until it is resumed from user space.
>
>Only schedule a runtime suspend if pci_dev_run_wake() is true. Devices
>that can't wake up no longer runtime suspend, even with power/control
>set to auto. Checking it when scheduling the suspend, rather than at
>probe and remove as e1000e and r8169 do, keeps the runtime PM usage
>count balanced if the result changes while the driver is bound.
>
>Tested with the 82576 emulated by QEMU.
>
>Fixes: 749ab2cd1270 ("igb: add basic runtime PM support")
>Cc: stable@vger.kernel.org
>Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562
>Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
>---
>v5: check pci_dev_run_wake() when scheduling the suspend rather than
>at probe and remove, which keeps the usage count balanced (Sashiko)
>v4: no changes
>v3: no changes
>v2: no code changes; mention the tested hardware
>
>Note: igc has the same issue: igc_probe() also allows runtime PM
>regardless of pci_dev_run_wake().
>
> drivers/net/ethernet/intel/igb/igb_main.c | 14 +++++++++++---
> 1 file changed, 11 insertions(+), 3 deletions(-)
>
>diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
>index 80ae03d..853bdf4 100644
>--- a/drivers/net/ethernet/intel/igb/igb_main.c
>+++ b/drivers/net/ethernet/intel/igb/igb_main.c
>@@ -5625,6 +5625,15 @@ static void igb_watchdog(struct timer_list *t)
> 	schedule_work(&adapter->watchdog_task);
> }
>
>+/* A device that can't wake up wouldn't notice the link coming back while
>+ * runtime suspended
>+ */
>+static void igb_schedule_runtime_suspend(struct igb_adapter *adapter)
>+{
>+	if (pci_dev_run_wake(adapter->pdev))
>+		pm_schedule_suspend(&adapter->pdev->dev, MSEC_PER_SEC * 5);
>+}
>+
> static void igb_watchdog_task(struct work_struct *work)
> {
> 	struct igb_adapter *adapter = container_of(work,
>@@ -5777,8 +5786,7 @@ no_wait:
> 					return;
> 				}
> 			}
>-			pm_schedule_suspend(netdev->dev.parent,
>-					    MSEC_PER_SEC * 5);
>+			igb_schedule_runtime_suspend(adapter);
>
> 		/* also check for alternate media here */
> 		} else if (!netif_carrier_ok(netdev) &&
>@@ -9741,7 +9749,7 @@ static int igb_runtime_idle(struct device *dev)
> 	struct igb_adapter *adapter = netdev_priv(netdev);
>
> 	if (!igb_has_link(adapter))
>-		pm_schedule_suspend(dev, MSEC_PER_SEC * 5);
>+		igb_schedule_runtime_suspend(adapter);
>
> 	return -EBUSY;
> }
>-- 
>2.56.1
>
Reviewed-by: Janis Edvarts Lacis <janislacis06@gmail.com>
