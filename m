Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089858;
	b=HVbdLflZI0TF+nyWQc5iIDw920ersBKLyidL0Hb7ns28xt0lEZ0s4T873NIamT+phfB8
	 xZ1j0bIVGuOmuwc6nsFpGnevwLb/4ZW9MFNTCvWkzdPqJjo8W53nQUH0uxKfbfhGpa1JI
	 VqoSCCKCJWCQCfgYNlmrKMrxv97qyWT6JcRfPjS6xiW19CZmfVSQpq7eXPuAAdBv1ydWq
	 dztoqp0MnLx5A7VdSvyiYxobk3mSwxcFYBDX8OBM3Dkj3lJgoLWvCcMGgPaX9es0ZPc8f
	 pKJglaDszvdoio4A+VszTgTFFgiylYZW326vNZR3yx7PlBGL1botGwXnkUstS8uYxVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089858;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dVwx70nrP09hKdCLftOKYZmPd1shB1KXePoygrQi6Jc=;
	b=W+ETbL64ynwfZ09Y6CXjzykN9+rklWqFscLaOMjrhdMYb2ObR1KWeIGCTI7XLmlKyGNn
	 pvtl3W9jl8u8cDuY8GzfwC34jF3r4Kqhvrp0mEAPKWMk2VM1z7UWwkLxZbXeZey7PexCh
	 wWjbx9fyzeJPA8OodI4tPe5L89vTUV+sKLfXsjJ3tF5dVapGoGSsB5VOATNvctjn95KIg
	 tTlJWIDR9cs71G2GEXtk0FrJh437mCeZB6vav9edcVkgY87fR7ttinJxgkRkaWyfhUuOl
	 d/7dv9CJnADThBvelHH8d9KT1x1thQMhGWUVD6GPfmOQhgkJUqzTzswRxEznaGVYIVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gh8frU/F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5111D606A336
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 01:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gh8frU/F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79CF71F00893;
	Tue,  1 Dec 2026 01:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796089858;
	bh=dVwx70nrP09hKdCLftOKYZmPd1shB1KXePoygrQi6Jc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gh8frU/FqZxqGUUp8Wo9IVTEXjAH07FXeBrHBTUVVyQkVdnwCbCY/iX+kHZ09xQpK
	 4l+ZYkKV73trSKcs+h+IvYqY8sBHpRYfGWfSFUsE80cXX9Ik5lwibcRcXKFnOJMpSm
	 3t1NNS6nhJKnehXnxuV5uB7qowJpsrpWy/UhazaRe1w2dyFS9mbQFbmrA0nvPDoXmu
	 KlnCmo19LbEQK5S5ZYt7MamrUU88P4PhYtipEnGqGddWVOiXtIcm/eCENL8u6Zb9bs
	 JP7C2inPLWVr2300UOIahtxTgoJC2ilvVmIGUhS9fnrhEHw2RE2dPWn4as95qba114
	 6kDpxws98gPjg==
Subject: Re: [PATCH net 10/14] net: phy: as21xxx: Fix LED hw control set for
 unsupported rules
From: netdev-bot+sashiko@kernel.org
To: cristian.ciocaltea@collabora.com
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kernel@collabora.com,
 netdev@vger.kernel.org
Date: Tue, 01 Dec 2026 01:50:57 +0000
Message-ID: <179608985700.3146.11686332387528441969@kernel.org>
In-Reply-To: <20261130-as21xxx-fixes-v1-10-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-10-1bd2eae6ccbc@collabora.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The code fix in as21xxx_led_hw_control_set()
  (drivers/net/phy/as21xxx.c) is correct.

--

net: phy: as21xxx: Fix LED hw control set for unsupported rules

With this patch, as21xxx_led_hw_control_set() returns -EOPNOTSUPP when
the requested rules match no entry in as21xxx_led_supported_pattern.
Before, it wrote event 0 to the LED register and returned success. The
patch also drops the zero initialization of val, which is no longer
needed.

> as21xxx_led_hw_control_set() looks up the requested rules in
> as21xxx_led_supported_pattern, but does not check whether a match was
> found.  If the rules are not in the table, val keeps its initial value
> of 0, so phy_modify_mmd() still gets called, overwriting the current LED
> configuration with event 0, and the function returns success.

[Severity: Low]
The code change looks correct. Could the commit message also say how an
unsupported rule set reaches this callback, and what the user sees?

The only in-tree caller of hw_control_set() is set_baseline_state() in
drivers/leds/trigger/ledtrig-netdev.c. The usual ways into it are
netdev_led_attr_store() and NETDEV_UP. Both go through can_hw_control(),
which calls hw_control_is_supported() first. as21xxx_led_hw_is_supported()
checks the same as21xxx_led_supported_pattern table, so from the message
alone the bug can look unreachable.

It can be reached through netdev_trig_activate():

drivers/leds/trigger/ledtrig-netdev.c:netdev_trig_activate() {
    ...
			trigger_data->hw_control = true;
			set_device_name(trigger_data, name, strlen(name));

			rc = led_cdev->hw_control_get(led_cdev, &mode);
			if (!rc)
				trigger_data->mode = mode;
    ...
}

as21xxx_led_hw_control_get() returns -EINVAL when the A_EVENT field holds
a value that is not in the table. as21xxx_led_brightness_set() writes two
such values: VEND1_LED_REG_A_EVENT_ON and VEND1_LED_REG_A_EVENT_OFF.

One way to trigger this is to set the trigger to none, which turns the
LED off and writes OFF, and then set it back to netdev. After that,
hw_control is true but trigger_data->mode is still 0.

Any later NETDEV_CHANGE, NETDEV_DOWN or NETDEV_CHANGENAME event, or a
write to device_name, then calls hw_control_set() with rules == 0:

drivers/leds/trigger/ledtrig-netdev.c:set_baseline_state() {
    ...
	if (trigger_data->hw_control) {
		led_cdev->hw_control_set(led_cdev, trigger_data->mode);

		return;
	}
    ...
}

Before this patch that wrote event 0, which is VEND1_LED_REG_A_EVENT_ON_10.
The LED was silently reprogrammed to "on at 10M link".

set_baseline_state() also ignores the return value, so the caller never
sees the new -EOPNOTSUPP. In practice, the fix just stops the register
from being overwritten.

Would it help reviewers and stable backporters if the commit message
described this path and the "on at 10M link" symptom?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc%40collabora.com
