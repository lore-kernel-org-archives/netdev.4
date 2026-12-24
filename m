Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798124193;
	b=be6MTnq1YXBdrcibyEpxjugP/k6Y3OqPZFkMoEKyVhX/elxj+gLqwrd0MPUF6nRgn65L
	 6/7KD6VA+ZPZHfA83JAKc2CU7G3c/RJbSIDmq9C+h9TdKeWOvs+6LIMolSoYMPEgtef5w
	 L/meVP1sM6c2JvS1UwQhAaJFBpOZTOjUE2jQ91bBryCfj0a5AWjgIBUHoejzGA1Q9eR0Z
	 3NFzFsbbHuVb3nnFW4V0Y6+Nh0oE1UDjOI1QTAZB1GYLmcDBJJhaeXqiaD7zbsArUbldh
	 raZTU3cBdtw6T5033QPUFa4i+mMKQWVAri9tDZNhqk2M4kHBItp+C82dUFfUnOjCstQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=NRYzr5gxrXTskK/sHeje9xb9fR10fNihNUknH6QlGZo=;
	b=SzjSw2/hjjDrh/cMf7R/EvY3hNvCdI/qm/CV2USoOwIb3JZf81p8NdLZEBbxjxuZOxrU
	 AqvUNMVWE6iaoPpLVcK/mtQw69KBBqBed6k5tDKccYA/D1OD6vH0L0/FhFSoGuHKhoqC+
	 oRQJ6ajobch84iQ0OHOVcqZL4iMm5tuNeKvy0aoFsEYuZJ18VPliWM1tlmI/w4IYcL99s
	 CU6XuPdmfUKaI7GLZSbxS/QoQrON0LbeGg0ylZbK67VZCWi8xgcw/3eF+WoxLsJjeH/Aj
	 UzIXHSEFRUUviFDUciUznDJH1ojBDHtEt8JLEAWQ257yh96IKEj7oYQV+666fv4clVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQ8Zq6ZV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB37606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 14:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQ8Zq6ZV
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3bed8664bbcso24105821fa.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:56:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798124191; cv=none;
        d=google.com; s=arc-20260327;
        b=FnexUUjJx6X7mF+poK3NYlL8CKI51jrf4n8iczvWzYLKKrIMIhtzFfuFk165WhrZyi
         Z8rkOWFq8GUbVZZCliD83LBrb0kCnaZxtXb6qoI1sS0WeQR1W+LyGFQXAsJbzXHGa2Ks
         NslIVUywIqmX9iEfnBMeHNuLrSdzu5B4qNAAV9mQHG/haHb8SnCtuQAx2SWXxU1BCBgk
         kWxAW3KTtUnCpWGJtuXQYilASevodTYlfDmy9adT5HjCVr6BoADqaZeCm2AXH363pKTK
         dxIUFJe284Dt0Z+INRqSC9POU31TSkzX4M2HBIlrDEZLSvpMUabsArKoY3km/vnW8u6p
         Dmlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=NRYzr5gxrXTskK/sHeje9xb9fR10fNihNUknH6QlGZo=;
        fh=j6qqZJdhzNXltw+8wVirqFK8XT63iiXJ04a/mPguJ/c=;
        b=hESlMqlSJV74WhFbi3eLIwiIkeRs9vrASZsCd8H3Xq3YYlmkxUBVH+IGa4Mx78BetL
         LlHw8pX9O1oqWsESAgcAUZnnDlzB/UgOFnrzI/ihBi0zfWV/20ZvoRvY/AfifRXx/vE3
         Cy70XcIpAC1r2CzZwNHSU+tScr3+fKwqQk9trw+WDbfnPVc9NJCdGPqg9GKlZHlZjh+E
         Jd1fCwLE8/hHyM4N7HL4YUSX0/710bTCY75nJpW+x97NqnHmj5wnWhds2E6LOOokjfOy
         COSxqwn4rSUMwc8cfqONUXEgw3NvTGqe1h9/9biwOi1E6k/odHmW1AXL8eFBUPg0vV+f
         DxAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124191; x=1798728991; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NRYzr5gxrXTskK/sHeje9xb9fR10fNihNUknH6QlGZo=;
        b=JQ8Zq6ZVq0SdII0TrGiFskG4bGz+wZpfecSxTow3pZe99PLMCX4cc5pDhLuV04pIEk
         rzjBCTdBUv/LhXPit12tsP/kbGsX0ORKPSq9x3Jbo7RlHWX15x9fWAv48wZ2IqZeI1tj
         UZTFPDXgihZpFnj2TOmKXufQxrc/9Lj94kNZmLzfvmHIJsmUQUH09+0bjzlveF+7wv2g
         /Vcms05PhrLnWPCTbApkwYCf7p8YW2FiSMaveYigi63pwj1biGpPjkIFF7jnVI0faN+s
         ELWTEYFuLw+J7PTjwA/AukfLvZAkpto1f4GfbyjOG9+Lp5olCglqxZBf2VGTt4L3AOpZ
         6iqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124191; x=1798728991;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NRYzr5gxrXTskK/sHeje9xb9fR10fNihNUknH6QlGZo=;
        b=mxe/+yQn4Do/wBNfbjrAuJy/yn4g9En//n68kInLhyKhCCH4alFcmDrBnSQJZylKou
         zZjU2ZM4hKB0R050LXADMNhX/reFZO1pbQGL0bSNjtnM6Vbm7JvKiHg0a9BySoVhxfU1
         OJMK2x/OCm9/34AzI9skPik4voL5/zWOIqLd2XpJoPr18ubwAF8KLDHlH7WOiM+kD15M
         XyMUqPxKctOE/2dyEvRVjt1N7BAIslf9txVDVpob9aiSMiZAlJHUy8RWiaM/cbeUEv0f
         oN/nWiaFkJ8uzx1i/A9JgfiAinbSttKaGdCSPNyxYEyaW0Xr1eqFxJFYe1bjF7m7WfwG
         dAIQ==
X-Forwarded-Encrypted: i=1; AL+hErGFfXsWj6G4+wOy1+1VuAgycj3GAwlpTGKPjlFR7bYIH7R8NCo8P/SVtJilimRD9FZkWjydm84=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtbM9H/ybVjPw8vU7e2bdX/pICiSkRcbp+53BxsH8Z9xYmrZtJ
	42sn1nrWPG16cuHRPBLzpwOhbtDNu0CNwRPMJXN2/jElLhSC2qaihljfJ2uVDYTT7VW75+isXKt
	ogOrz+4hQG6Mi8gYLTa5AkScdxwUrzl0=
X-Gm-Gg: AZFdTZc67tH2dBivHo/fVwFF1u3lzI8Rs2pZhokI2Kb/U9JuFMcfPj/HV4E8FHbi9Qf
	hGn3buSw0XOuof1TQk5PeMtxIps+Z9dV4Xxpe0cv0IHLcVKcHiFEHfT1ZfpM8ktCYVRE4RO2QV0
	2fgCulBMDncLavybeCPiFycc6NpJz7h+gqGk+lJ+xeiejNdmlpSreX7yCVIVPRC60iageUniTLe
	vW9CIMgPxBzBS/QPxq0ELqfZzI/T/zQg9GOu16SlZxNFwgTgYSmls5Q8Qvm/MOdhnf6iKsR6qJy
	CJr3eUN7Ic7o2XvEVqt6VY4G9vABfaV8Yhy9su2v1n38CtdqNXP4sNHLdPzg8DcY5w/+1dxrl6T
	dFaUxrXbkapa9GQgelllJpzvxblPoYypkMAwGFNs2AVuwxOfKMAlH5OmVHQ==
X-Received: by 2002:a05:651c:2106:b0:3bc:cff7:2e8f with SMTP id
 38308e7fff4ca-3c25367e384mr23119851fa.9.1798124190811; Thu, 24 Dec 2026
 06:56:30 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 09:56:30 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 14:56:05 +0000
From: "#" <andrey.vd@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:56:30 -0500
X-Gm-Features: Aa3M54ojbqp_i1lMrpIzQ9d7j0oa9M7KZraUQjy1SOQvVxc0rNThgozbQgJQyps
Message-ID: <CAH5G9bCRmYMA0jY1VQhjWw=K5yW33NRJkvViuZyJ0feXJqO7SA@mail.gmail.com>
Subject: [PATCH] leds: trigger: netdev: restrict notifier to init_net
To: lee@kernel.org, pavel@kernel.org
Cc: griffin@kroah.com, linux-leds@vger.kernel.org, netdev@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Andrey Vdovicenko <andrey.vd@gmail.com>

set_device_name() resolves the monitored interface exclusively in
&init_net via dev_get_by_name(&init_net, device_name), but
netdev_trig_activate() registers a global netdevice notifier that
receives events from all network namespaces.

When a container runtime (e.g. Podman, Docker, LXC) or `ip netns`
creates a virtual interface inside a non-init namespace whose name
matches a monitored host interface (commonly "eth0"), the NETDEV_REGISTER
or NETDEV_CHANGENAME event matches trigger_data->device_name and
replaces trigger_data->net_dev with the container's interface.

This breaks hardware-offloaded LED validation (validate_net_dev()),
overwrites supported_link_modes so link speed sysfs attributes
disappear, and when the container stops, NETDEV_UNREGISTER clears
trigger_data->net_dev to NULL, leaving the host LED permanently off
until device_name is rewritten.

Use register_netdevice_notifier_net(&init_net, ...) and
unregister_netdevice_notifier_net(&init_net, ...) so the trigger only
receives events for devices in init_net, matching the existing
dev_get_by_name(&init_net, ...) lookup and avoiding unnecessary
notifier callbacks for container namespaces.

When a monitored device is moved out of init_net into another
namespace via dev_change_net_namespace(), the kernel emits
NETDEV_UNREGISTER in the old namespace (init_net) before moving it, so
trigger_data->net_dev is still released cleanly.

Cc: stable@vger.kernel.org
Fixes: 06f502f57d0d ("leds: trigger: Introduce a NETDEV trigger")
Signed-off-by: Andrey Vdovicenko <andrey.vd@gmail.com>
---
 drivers/leds/trigger/ledtrig-netdev.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/trigger/ledtrig-netdev.c
b/drivers/leds/trigger/ledtrig-netdev.c
index 5b01324..e93acf7 100644
--- a/drivers/leds/trigger/ledtrig-netdev.c
+++ b/drivers/leds/trigger/ledtrig-netdev.c
@@ -775,7 +775,7 @@ static int netdev_trig_activate(struct
led_classdev *led_cdev)

 	led_set_trigger_data(led_cdev, trigger_data);

-	rc = register_netdevice_notifier(&trigger_data->notifier);
+	rc = register_netdevice_notifier_net(&init_net, &trigger_data->notifier);
 	if (rc)
 		kfree(trigger_data);

@@ -786,7 +786,7 @@ static void netdev_trig_deactivate(struct
led_classdev *led_cdev)
 {
 	struct led_netdev_data *trigger_data = led_get_trigger_data(led_cdev);

-	unregister_netdevice_notifier(&trigger_data->notifier);
+	unregister_netdevice_notifier_net(&init_net, &trigger_data->notifier);

 	cancel_delayed_work_sync(&trigger_data->work);

-- 
2.56.1.windows.2
