Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386056;
	b=FQaMWxGPomoKajHfQO/DxulydwyLqN/rQOmnU6Yuhly49mdtI8SEjP6xmHuH4mdfkSIt
	 quT/L+R+zsnfvl4vhmimIDrC4l1l3errzbhppYecMkvaz7ep8J/3NcwBL9o570PJIy4cP
	 nsh4udtb0bOPxi791x7M4Bq8xGUG/tl3bOkXxyOPI/GM64vV8i+fQvxiXkr4SkuJYqpui
	 6qmfDf2NwZiC+V/DnaFQlYaayBQb2zHtd2BKnP7CBKUuD/PFBKGYQ1F+e+6UyrE4m5zgz
	 LSD1vVAF01VS7Fney4So5uGEbUmR2jVr3kVY2gEZqdgGhR5TQyAWhLb6jPUYeDQiQgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FAoynNxiIfWEI5328lniKs43FyuUdbRQtuvHdNgiywI=;
	b=FM3FaT2pJ0NAKnUnro0U8MJHy3mgF8hbqFOYJBRNkubr1//kIOIWoQVun6GAw+aXsUnL
	 5Oxkg43lHIbkGyI9je7PS3W1RVFeTOsPcz86O3+fcx38u+KbKrgJzuHCnY7FkQQWKPUUV
	 wXZNGinoGonI+pc9gMlnUafl8ItOWHIS9BRZ3EtJOzqMdSRXsKCFikrw94v1BnUEECiZY
	 9yswnvtSRRczKPbtIGhhJOrJYTFCwhljD42RxFvC8y4VIg+arvlJ8LalJi2JW/AWdLsP/
	 MJk+qwJkrH5Vl+2iG0fcDcdPVuHMzfKl9CgdZJxJGC64cepOh+e5z8uoMkrJzwjb3gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwhmVH2R;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287F9606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 287F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwhmVH2R
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2c0e6653so269598185a.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797386055; x=1797990855; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FAoynNxiIfWEI5328lniKs43FyuUdbRQtuvHdNgiywI=;
        b=kwhmVH2RG/Ahq6cKu3+P2fqfJlSiSGnMqoJT0fHGvdEf6Uokl8v5prBGKBUfJBN/TE
         yMOGakTtplPMKtqAUiExu8xIbJ3FtoBE48DeqRgzALD+jLvrb+WGDfSxIzZNPs4zWQI1
         iKHr0xv31FFWgT/ahHrzHyzxUDL2RtElTZdZzYNrUNRnrdQv8HO9YlrNMP6E2EdrvAhQ
         Co5KSvKg2lVQUnrk3dBeLweP3zXaApbEdGZQ78iYF8f6MoORsz83ejvnLvMO4ZCiKl2q
         R2y4HCBm9r3sFSnM8dXMSYO2vuCmkFJr03Njr1G3H5iE4GY6inimgtczqkuc9/GRxO44
         s6MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386055; x=1797990855;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FAoynNxiIfWEI5328lniKs43FyuUdbRQtuvHdNgiywI=;
        b=stlJaS+S7+aKQ2LjQxm3ITuyqsProng/r0GqxSCRx2EHXbK3hHbj7ycVBn2+FbE/W1
         02GVh+sJ4r3Q3iZ20CDmOU5aegYZNn1L12EDHpB2zfBiUU1mydnEOYTb5eNhynJyE6Ro
         x2lBIBgt+tJlSPJxNbE3Qh+g5nzTX3EvLBNmwcX9NqKp1qj5QBMq4hZyVmO1GoYDennQ
         F8sANKsx6qcck2Mg8Y7Oo7iKp3zQc0bynk7EYWUJ+X+8pNMZ9Q0XrfE7ZPnijQdBTRa9
         CiXiRNthneDUd7WxaGWd7cezz5LmxxMcbVRi0mdCbGspspglQM5JOKPskF19+QSMtIev
         zf8A==
X-Gm-Message-State: AB4q+uEbgboKunFEVxoR/R/8ZIYqCJ4ICW8ApVICgnr2bH+Mynbfk5P7
	dzNhC5rFSWy/Ba66CpeoTfHEIj91ZLK/brFRGgOktpT5Bv9F2RWDtqIFTclrf+cRjg/VM4PlLEL
	e29eiF2EyCg==
X-Received: from qknvu9.prod.google.com ([2002:a05:620a:5609:b0:94c:9bac:9957])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:8198:b0:93f:2ae1:ea06
 with SMTP id af79cd13be357-94d46a9c4a6mr162185185a.44.1797386054892; Tue, 15
 Dec 2026 17:54:14 -0800 (PST)
Date: Tue, 15 Dec 2026 20:54:14 -0500
In-Reply-To: <20261208-fcs-v6-0-373023f21361@birger-koblitz.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208-fcs-v6-0-373023f21361@birger-koblitz.de>
Message-ID: <willemb.12089b7e97c83@google.com>
Subject: Re: [PATCH net-next v6 0/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
From: Willem de Bruijn <willemb@google.com>
To: Birger Koblitz <mail@birger-koblitz.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Birger Koblitz <mail@birger-koblitz.de>
Content-Type: text/plain; charset="utf-8"

Birger Koblitz wrote:
> The AX88179A-Chip family supports reception of the FCS
> at the host. This is configured by enabling the AX_RX_CTL_DROPCRCERR
> flag in the USB-adapters RX-controls. For AX88279-based adapters,
> the flag has already been always set in order to receive
> complete frames, however, the FCS is not necessarily usable, as it
> is only part of the transferred up-to 8-byte padding area, and for
> some frame-lengths only 2 of the 4 bytes of the FCS are transferred
> to the host.
>     
> Note, that the AX_RX_CTL_DROPCRCERR flag has no influence on dropping
> of corrupt frames already by the USB adapter, even corrupt frames
> are always transferred to the host.
> 
> Add Add NETIF_F_RXFCS and NETIF_F_RXALL features for
> the AX88179A and take a trailing FCS into account for MTU
> verification when checking packet length in rx_fixup().
> 
> Also add code rx_fixup() in order to Count dropped packets and those
> with incorrect checksum.
>     
> 
> Suggested-by: Benjamin Larsson <benjamin.larsson@genexis.eu>
> Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
> ---
> Changes in v6:
> - Do not recalculate AX_RX_CTL_DROPCRCERR based on features in ax88179_set_multicast()
> - Correctly initialize set_multicast work and rx_ctl_lock on AX88179A
> - Cancel set_multicast work before stop()/suspend() stop RX
> - In ax88179_deferred_multicast_write() use locking to prevent buffer tearing
> - Use spin_lock_bh() instead of spin_lock() in ax88179_set_multicast
> - Also count packets without AX179A_RX_PD_RX_OK as errors when they are not dropped
> - Link to v5: https://lore.kernel.org/r/20261206-fcs-v5-0-b84878a684f2@birger-koblitz.de
> 
> Changes in v5:
> - Put all fixes regarding AX_RX_CTL_DROPCRCERR into first patch
> - Protect AX_RX_CTL writes via spinlock
> - Defer multicast register updates into ax88179_deferred_multicast_write()
>   work so that they can sleep
> - Link to v4: https://lore.kernel.org/r/20261204-fcs-v4-0-32773b612c81@birger-koblitz.de
> 
> Changes in v4:
> - Add locking for changes in rxctl
> - Include read-modify-write changes to rxctl in commit message
> - Add comment to explain AX_RX_CTL_DROPCRCERR behaviour
> - Link to v3: https://lore.kernel.org/r/20261201-fcs-v3-0-6c355917b17e@birger-koblitz.de
> 
> Changes in v3:
> - In ax88179_set_multicast() make sure the behaviour for the older
>   AX88179 devices is not changed
> - Improve error checking in set_features()
> - Improve lower packet length check to take FCS into account
> - Link to v2: https://lore.kernel.org/r/20261129-fcs-v2-0-f60d6b105a15@birger-koblitz.de
> 
> Changes in v2:
> - Do not clobber rxctl in ax88179_set_multicast(): read and update it
> - Use netdev_features_t for features in rx_fixup()
> - Do not include FCS trailer when NETIF_F_RXFCS not set
> - Count rx_errors together with crc_errors as per definition
> - Link to v1: https://lore.kernel.org/r/20261127-fcs-v1-0-0c4ede015bf5@birger-koblitz.de
> 
> ---
> Birger Koblitz (2):
>       net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip dependent
>       net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A
> 
>  drivers/net/usb/ax88179_178a.c     |  6 ++++
>  drivers/net/usb/ax88179_lib.c      | 58 ++++++++++++++++++---------------
>  drivers/net/usb/ax88179_lib.h      |  6 ++--
>  drivers/net/usb/ax88179a_devices.c | 67 ++++++++++++++++++++++++++++++++++----
>  4 files changed, 102 insertions(+), 35 deletions(-)
> ---
> base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
> change-id: 20261126-fcs-afccb4a76dd1
> 
> Best regards,
> -- 
> Birger Koblitz <mail@birger-koblitz.de>
> 

Please address or rebut the unanswered Sashiko findings in v7, in
particular the High-severity autosuspend deadlock from cancel_work_sync()
in ax88179_suspend() (patch 2/2)

pw-bot: cr

