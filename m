Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798768415;
	b=roupKAzdr7h7slLXjLMmQjWUJnwOCTghlyQ4XP3YYsmjSoffv7J3SFZVe51uBvIwZU9M
	 0bnLPk4M/tKWamCvGraXje2NTI/ZQ/XaYMDUHsFHW30PaszqwruqOxqm82RtAmEs+XCg3
	 +1srhhEdeyyMMPcO6btIy1Ke/oCfROBzyYFqIw9pyElIvtrlSQpsttNyJLalq7DlPrxhI
	 Mgc2q2NqlN1pR4SKjCc4kRfQmYFBZs3ZGU2Ko7+t81F4T3S0g3r6Ly5ijAzrHJzhPlqwa
	 43J2v+S2z57b5p2wattqXJ11rCDY7emFW4ip4SxuRr590bGFFTLid7Milb7tG8W21GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=9U9QYk7dE91IlMuhIaMUtQGl6yviyyMUhjCEAkcteq8=;
	b=oTbjl9E0sdPP3o3RuMuWzhdOWQOEgPVh5TU6V5C5ezArNSLawJl+xDh3HtmUlpwvAgcC
	 NIaXyq5R+XJWcwy+be2Digph8MDoHJ1gROS3Z3t8m2mXJxpUH7a2JrYByS8fhBy6ZpFkG
	 7lcX//GVGm99T1Oa03ebo464Cimx5kJOZtVR21u/V4uutMi6mxibSopOVeK8K2Wm2I0HN
	 8SI8GRWzs898yz1VK2cJhgAXe8ulwAtvRsJY/YNehnmhw5KZvDyHLR4fZYQ0lyrEiyfns
	 AGrt/mzDgO5yf74+6m8pI9qkjwN2AT7AOogPrwIvuRRzgx5WcnxUt/fzSfZQti5fS+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9K5A6ts;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE308606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 01:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE308606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9K5A6ts
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6820c83584cso7155902d50.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:53:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798768414; cv=none;
        d=google.com; s=arc-20260327;
        b=ru0GgVoarr2/644ikdvIAu42yOp/UGVbZuA12WBBG14hD67CFfaywq1MOn1l+hWxui
         G7JHVMmn4bBKpy7J11+9GwrZtqc3XNXFlHY12J/K5RVVkAI5v+bF9rfO+I7YE9RGVUGy
         gWQR7W95n14GW3j3cNDgWUSDG0Bfnc0RQg7qb+d1AeA+yvNY4zD96qy1sM7vw2jrt7yY
         ncR/p38VGZrECuwQ8YUfJFTAoQ5rAE+ZHLCyaTKiB3WPjisVGvq02a+y3NrPX/SIyiGG
         +aU/cYg2EOUnNpmSAqS30WUtpW4dWwxX7MOydXsm5x2lvG0YNye4GfnnNQyfynliVzyb
         VqUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=9U9QYk7dE91IlMuhIaMUtQGl6yviyyMUhjCEAkcteq8=;
        fh=CmJ0d+JHguSWi28a8w8ttuuW+tUARbrwXqTsIs1CEJI=;
        b=P2gM70lM/Zee0G/YnQqEwPBHFJovPvYOpF2JbddkWe/ULw4Ue7EM4ijhEPoCTVez/H
         3C7r/NcZ52Rfcu0qvO2uuHUmgzZ5vcgXiHVut8hyUsYAN0Ip9p2QxCtjfiAdKXpw3Lj1
         ARzoMKDLZw7aVKzw0p3LyGP6xC8s9rH+a9+Sb42GqIJIxhoXhQe3cH/F7tcV1DI8gTF7
         x71lL15l1ejFGdivhgedZXMTjQ2jeWHPZG6qAgveqHcuspS5AK2uQnznOUu0FHpYdSGY
         3CAuLyfMDWEKml/R4QUx57n0kDGnwYWDfaX1YRw7ms89hfJNxiNeABGDcImHKBGIpV0a
         zIPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798768414; x=1799373214; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9U9QYk7dE91IlMuhIaMUtQGl6yviyyMUhjCEAkcteq8=;
        b=y9K5A6tsfA9oksAgO2/XZYbGYq6cCk/b2W+9OzK+Elym1aI2XKDb+vWIr8KpG7za2w
         3AOxVvwrphU3GfzFdfnE4Ydu6oPl/gko3Uo4oi8jyCtphrd2dDeDcR+cJCVEw/f1FQfr
         WwVIcdzcKt+E0h4kQFiLJTKRAxq685Dk5g+jq27Y2mDIh9mfcCU2GnusEi9JQKhtqm6N
         XM7C+0rxWKPnGkDT2CE8eoVChNBA5ctEXf6tmu4g/GlNlWAuq0iZeztqF6Dx8NC+bidu
         Z5OcXyCXpBFnxxV6qB+L+6R79vGoLLd392vn7CHtBYxi2XvzqxBwAUxi4RDiGxot8aa2
         Zo0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798768414; x=1799373214;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9U9QYk7dE91IlMuhIaMUtQGl6yviyyMUhjCEAkcteq8=;
        b=lc4lsXWGTUwdHjFZN+fjrlaDju7tVvWW1gstqLVBcD/SdNfYGkndY3hcdqUjdTy5Qt
         a9ikcIbrgEVrWVxS8EKSHaADO7jre4kVtNN3skyr4kLwD4TvU14EW7SDC0dJc3ByR+uM
         nAvM46+8w28xey/1NDz+8DJk33YYcjyRq7UQaCOOpGaV7+vE683N/EvebsJTdj+OY/57
         Q4uYCi3dXAQZ/udjtoRxwwsh7E4gwl1d3qT0sxoqU8SL/1h/saXgoXz93XTsEZS6mPUn
         udtFLpwDeQuR8AWmc9PHmojOUox+WMSeVWNe5BQSIPyHKtHuJvPvJMoKJUA08vG97uvi
         ielQ==
X-Gm-Message-State: AB4q+uEQ2WFZCHqgDPLfu+Lrcxy6PUpWMNHKzG5ffCMplNhpzFzWAuO3
	rLMpacRYeGJl8KHSxFQkw6htT89+l8Z8ArPPUZw62Ao6pYdT71r9YUcnyP222xQrGf9lX9v6gaq
	8kDPTmP9M7vVVtjm1/Iu/4P+z3YWxl9EAuM8uxbY=
X-Gm-Gg: AZFdTZfQ9/N6+pPw97Ihi6umdM9q3eZrUM04sXxOZSz4IIGMiqLTFBjy8Zn9Xi+kbQs
	ya4yL8lAFlWOumIAhUOIl0B1dD6JiHkyEuR7AOiwHYVDqDCxpneiFlCwN2mdAemChzdQqlZs5hm
	GejQmVWJfnw6eAEQa5QsV7xnJJb0qwUgp1tgFDUHJtLJKf5AUFAIZ9ZDVeWGeGcz2NckbAzWwJd
	sMwQPIjKJ036CsxrizIU/MnZDAw/qkk9UmWgp0ZL/Sew+s6eXU6Fs6KLzEBcmp1GbeCxWHWkiL1
	3Go+7maOjoHyLsyOJgFhvCrPqD+vHF5XkkxAwEr/KcPMZcA70uxbckiW2Ttuddc8RgFFV59DVWq
	IIhmWZSWRKuSU3XZV88pZfKI5F47FcT/pMuh/94FjMpR+Vw46Jd3TKZkJicn/ZkvZ9KXG5bFcRy
	wVvmuUkvDwDPGBmcE7H77if2RabrVbebeMBqIG2zNs73l0Umi8nqhgnoJ6yCIrhAeG31m9rq3Ub
	P4=
X-Received: by 2002:a05:690e:4012:b0:681:f2a6:bd6d with SMTP id
 956f58d0204a3-6820eb922c3mr6204526d50.139.1798768413894; Thu, 31 Dec 2026
 17:53:33 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Khoa Truong <foureight84@gmail.com>
Date: Thu, 31 Dec 2026 17:53:21 -0800
X-Gm-Features: Aa3M54rFCVnwJBIS3QNjD1DKDzDybdKXi8dGNr5MNlBXNM8oAdnk_-ufiIJ7Y0c
Message-ID: <CACh_WdwauToKD1OtWXLkJV1VCXTqDKpE7rUYe5e8jGO90ECkpw@mail.gmail.com>
Subject: igb: I350 with MAS never links with a copper SFP, resets in a loop
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Content-Type: multipart/mixed; boundary="00000000000057fd7d0663f86850"

--00000000000057fd7d0663f86850
Content-Type: text/plain; charset="UTF-8"

Hi,

I have a Cisco ENCS 5400 with an I350 (8086:1522). Two of its ports
have both an RJ45 jack and an SFP cage, and media auto sense (MAS) is
turned on in the NVM.

If a copper SFP is in the cage during startup, the port never links.
It resets more than once a second and the log fills up with this:

  igb 0000:02:00.1 nic3: MAS: changing media to fiber/serdes
  igb 0000:02:00.1 nic3: Reset adapter

It happened on 2 out of 2 cold boots. Setting the link down and up
doesn't help. Plugging the SFP in again while the system is running
usually works. The RJ45 jack on the same port stays dead until the SFP
is removed.

Kernel: 7.0.14-15-pve (Proxmox). The code is the same in mainline.
SFP: FS SFP-GB-GE-T (1000BASE-T)

You may be able to reproduce it without a reboot: leave the SFP in,
unbind and bind the port in /sys/bus/pci/drivers/igb, then bring it
up. One of my early test builds looped that way, but I didn't try it
with the stock driver.

What I think is going on:

1. The driver reads the SFP, sees 1000BASE-T, and sets the media type
to copper with SGMII.
2. igb_check_swap_media() sees copper and takes it for the internal
PHY, so it swaps to fiber/serdes and resets.
3. The reset reads the same SFP, sets copper again, and it starts over.

Stopping the swap isn't enough. igb_watchdog_task() also forces the
link down when the media is copper and MAS is on, so the port stays
down even when the PHY has a link.

The attached patch skips both for a plugged copper SFP. If the signal
is gone for a few checks it still swaps, allowing the RJ45 jack to
work again after the SFP is pulled.

It looks like this started on the I350 with fb2308ba16bf ("igb: Enable
media autosense for the i350."). That's based on reading the code, I
didn't bisect it.

Tested on 7.0.14-15-pve:

- Copper SFP: links on 3 of 3 driver reloads and on a cold boot. An
earlier version, without the copper_tries reset in the watchdog,
linked on 6 of 6 reloads on the other port. 20,500 pings, no loss.
- Fiber SFP and RJ45 jack: both still work.
- Pulling the copper SFP: the RJ45 jack takes over.

Not tested: a mainline build, an 82580, or any other copper SFP.

I used Claude to trace the problem, write the patch and help with this
report. The tests were run on my own hardware. The patch has no
sign-off, so please treat it as a starting point.

I still have the hardware and can test other fixes.

Thanks,
Khoa

--00000000000057fd7d0663f86850
Content-Type: application/octet-stream; name="igb-copper-sfp.patch"
Content-Disposition: attachment; filename="igb-copper-sfp.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mycbxqq70>
X-Attachment-Id: f_mycbxqq70

IGRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYi9pZ2JfbWFpbi5jIHwgMjcgKysrKysrKysr
KysrKysrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgMjUgaW5zZXJ0aW9ucygrKSwgMiBk
ZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZ2Iv
aWdiX21haW4uYyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYi9pZ2JfbWFpbi5jCmlu
ZGV4IGIyZWZhMGEuLjEzZjdlMTAgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2lu
dGVsL2lnYi9pZ2JfbWFpbi5jCisrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYi9p
Z2JfbWFpbi5jCkBAIC0yMDQ0LDYgKzIwNDQsMjQgQEAgc3RhdGljIHZvaWQgaWdiX2NoZWNrX3N3
YXBfbWVkaWEoc3RydWN0IGlnYl9hZGFwdGVyICphZGFwdGVyKQogCWN0cmxfZXh0ID0gcmQzMihF
MTAwMF9DVFJMX0VYVCk7CiAJY29ubnN3ID0gcmQzMihFMTAwMF9DT05OU1cpOwogCisJLyogQSBj
b3BwZXIgU0ZQIGlzIHJlcG9ydGVkIGFzIGNvcHBlciwgYnV0IGl0IGlzIG9uIHRoZSBTZXJEZXMg
c2lkZSwgc28KKwkgKiBpdCBpcyBhbHJlYWR5IHRoZSBhbHRlcm5hdGUgbWVkaWEuIExlYXZlIGl0
IGFsb25lOiBhIHN3YXAgcmVzZXRzIHRoZQorCSAqIHBvcnQsIHdoaWNoIGZpbmRzIHRoZSBzYW1l
IG1vZHVsZSBhbmQgZW5kcyB1cCBiYWNrIGhlcmUuIFdpdGhvdXQgYQorCSAqIHNpZ25hbCBmb3Ig
YSBmZXcgY2hlY2tzIHRoZSBtb2R1bGUgbWF5IGhhdmUgYmVlbiByZW1vdmVkLCBhbmQgdGhlbgor
CSAqIHRoZSBzd2FwIGlzIHdoYXQgZ2V0cyB1cyBiYWNrIHRvIHRoZSBpbnRlcm5hbCBQSFkuCisJ
ICovCisJaWYgKGh3LT5waHkubWVkaWFfdHlwZSA9PSBlMTAwMF9tZWRpYV90eXBlX2NvcHBlciAm
JgorCSAgICBody0+ZGV2X3NwZWMuXzgyNTc1Lm1vZHVsZV9wbHVnZ2VkKSB7CisJCWlmIChjb25u
c3cgJiBFMTAwMF9DT05OU1dfU0VSREVTRCkgeworCQkJYWRhcHRlci0+Y29wcGVyX3RyaWVzID0g
MDsKKwkJCXJldHVybjsKKwkJfQorCQlpZiAoYWRhcHRlci0+Y29wcGVyX3RyaWVzIDwgNCkgewor
CQkJYWRhcHRlci0+Y29wcGVyX3RyaWVzKys7CisJCQlyZXR1cm47CisJCX0KKwl9CisKIAkvKiBu
ZWVkIHRvIGxpdmUgc3dhcCBpZiBjdXJyZW50IG1lZGlhIGlzIGNvcHBlciBhbmQgd2UgaGF2ZSBm
aWJlci9zZXJkZXMKIAkgKiB0byBnbyB0by4KIAkgKi8KQEAgLTU1ODAsOSArNTU5OCwxMiBAQCBz
dGF0aWMgdm9pZCBpZ2Jfd2F0Y2hkb2dfdGFzayhzdHJ1Y3Qgd29ya19zdHJ1Y3QgKndvcmspCiAJ
CQlsaW5rID0gZmFsc2U7CiAJfQogCi0JLyogRm9yY2UgbGluayBkb3duIGlmIHdlIGhhdmUgZmli
ZXIgdG8gc3dhcCB0byAqLworCS8qIEZvcmNlIGxpbmsgZG93biBpZiB3ZSBoYXZlIGZpYmVyIHRv
IHN3YXAgdG8uIEEgY29wcGVyIFNGUCBpcyBhbHJlYWR5CisJICogdXNpbmcgdGhhdCBzaWRlIG9m
IHRoZSBwb3J0LgorCSAqLwogCWlmIChhZGFwdGVyLT5mbGFncyAmIElHQl9GTEFHX01BU19FTkFC
TEUpIHsKLQkJaWYgKGh3LT5waHkubWVkaWFfdHlwZSA9PSBlMTAwMF9tZWRpYV90eXBlX2NvcHBl
cikgeworCQlpZiAoaHctPnBoeS5tZWRpYV90eXBlID09IGUxMDAwX21lZGlhX3R5cGVfY29wcGVy
ICYmCisJCSAgICAhaHctPmRldl9zcGVjLl84MjU3NS5tb2R1bGVfcGx1Z2dlZCkgewogCQkJY29u
bnN3ID0gcmQzMihFMTAwMF9DT05OU1cpOwogCQkJaWYgKCEoY29ubnN3ICYgRTEwMDBfQ09OTlNX
X0FVVE9TRU5TRV9FTikpCiAJCQkJbGluayA9IDA7CkBAIC01NjAxLDYgKzU2MjIsOCBAQCBzdGF0
aWMgdm9pZCBpZ2Jfd2F0Y2hkb2dfdGFzayhzdHJ1Y3Qgd29ya19zdHJ1Y3QgKndvcmspCiAJCWlm
ICghbmV0aWZfY2Fycmllcl9vayhuZXRkZXYpKSB7CiAJCQl1MzIgY3RybDsKIAorCQkJYWRhcHRl
ci0+Y29wcGVyX3RyaWVzID0gMDsKKwogCQkJaHctPm1hYy5vcHMuZ2V0X3NwZWVkX2FuZF9kdXBs
ZXgoaHcsCiAJCQkJCQkJICZhZGFwdGVyLT5saW5rX3NwZWVkLAogCQkJCQkJCSAmYWRhcHRlci0+
bGlua19kdXBsZXgpOwo=
--00000000000057fd7d0663f86850--
