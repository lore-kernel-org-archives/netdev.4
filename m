Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798115815;
	b=QfQeBDcKVBuTh6CrF3bBc+skWav+2RruTYboa7QARrlfqe/80a6DOtYrY41J6HmQUSx9
	 gkaIs5sVKl9NVAb27d6nWYk1RhYJjdkCQUCmwpiZawk4wx0rX/b9+LYIBbOaq8vmYu2zz
	 LVJ+Sl9MbLfa7YCWO6Ookj0TTmNzy/qBquAvg69/ENBT2cscLMIlY6RlCmlHcuH+eKs4v
	 MGzjQsHS3aU2fSc6l8x83Uzl5x943cr5LxsmlpKFMQiJ/8reOTvs847hXY2qVGwaRf+SE
	 K4qd32qPl8bTMB6DYUYRvOumaH4MChm/o9Fl+KvNQK+3xaFGFbVnLrYE0YkmOZPGASw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8iHultF5M+kcdAbHLk5BGJT1P8cAybRpeaF/M7DikdU=;
	b=y6ug4BpZFTdAGeO1HJ8J56hbPABEgAzz+9OefBt2LCnkxNXfxH9Zs/LoMB9v4lLMyokZ
	 YZqG9rn2P4PO5Bh2JUdCp6/arNNd+HKD+xFKu3w5jt7h1KagxgEqU9G38xSBipLhRLv3A
	 szPEDSS0os0K8BbI8h8VwWH37gg8aIO9OC9+Z0QP0gRvSXP9v6GrKoutI7ewWOI6iCxld
	 hu3gvB4SyWv+hmZ5gWvL7GcgDfRRNGMvHqgJEZzX2Csk5qIkCSBZinimA+J6l8P3ObizB
	 RpotqgoqaDPyI46FsgyfQbHSXYDSFZc8nIncZYN3Uqo9K4d/mYqFEEEKGXgzO7VfE9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOgXu4Q0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C338E606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C338E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOgXu4Q0
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55fd7f75ff2so26533521cf.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 04:36:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798115814; cv=none;
        d=google.com; s=arc-20260327;
        b=GXN8xN+M2OjXCATuUAKF6NJGqqImxB+JbjGZz7o72GkdC9PmPr1PhnvepyppOzvsrK
         H30UN7UGL+L9iIHsSKXlryjgobs7j89dXEBTTapj4l/xa5M87obp/ZHYIyG9IMt53LXr
         c4NH3CrnerPv9JXjHkA6lKNBMuPax2Am2Ig56Mr6iCdDSOlR0BTTtJ7YvHNlqSaqG35o
         WE15il3XmqTQo42UtqNtvDGoHwIRPqJnJpRdCyMx27BUiePOoIOkBWWcwIa2CHXr0bPE
         W/69xqqi5nxWR2+sq3IIdyIY7uB+QwyEGIjQ+yYhsOt8Qktsneuj00HVmILJMkTXRK+o
         Oeow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=8iHultF5M+kcdAbHLk5BGJT1P8cAybRpeaF/M7DikdU=;
        fh=DylkU1tuXGxDafhfVRZrDlIEflEtiV2LCLGXqjHa3E8=;
        b=sA0a1TSGyYa6dH+KLCBdoyK3R9nygLFsSLhtO3oG2ulru8UtSxiERptACMraezgHPx
         hwLLxjajCX9DRyF4bhh8prnAnwyv1UfD2ZTXGT1XojH6jPIQ/enUNC4IEZsZts5N4OLf
         x77PJvoSCh4K6xXRDlro4KeltC0LEMid6IiCgxqJ7vl2WkrTn/zg6z7/MMABT8k2rFyq
         p858xXFnQRJLE8lkoSuIovH21urcIWOmG1e2WJg933ba6ylBAzInJZu6MFvhinjPe7A5
         sAQKzdjXLMyBAxZaFSKcGW32Jsx8iUpqbWd5n5miM4ULO+sBjUQkWgeLGVz8J4L9y0mu
         p5Vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115814; x=1798720614; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8iHultF5M+kcdAbHLk5BGJT1P8cAybRpeaF/M7DikdU=;
        b=GOgXu4Q0DIm+3IlFXxegdcbRNbNxsET2occ7rX+3ZSyXyoQsGUWQq+OUVObOCCGAFQ
         GMwnW77r3liTcCDhOiPREDCb4oXexDTgXIUoTh3n4HSCsrO/1bVTNGM3ctxSL6PfJKmK
         MlQdU9b1kc11WFADAHtyHVAfqUfs5QbM3ovYvc5ecmJrf89ucE6sxh7J4+u+bE1Yqtof
         AEJzUJF2MFM23Xqtykm301UbvV9dfeTGoAflAB/bVGxqPqqYOET4AGBHn40Ix+tO2zQL
         ffTXOkF34TmtnRr3afvRX9LwBmcfpQHBDqTxk8RmrlgLcVJnXi8dsqUCZuAtIJFyqAuV
         4OOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115814; x=1798720614;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8iHultF5M+kcdAbHLk5BGJT1P8cAybRpeaF/M7DikdU=;
        b=dPBMP62y1YG8NGjCcHhQmyf5e6k159U99aMTAnxEu1Cyo1du6kHP2ZqD08hQxX1q7F
         oIdp2zmM+dNl64quH42bszN1IoEkNy1wlvzDq5oUKMXZw2sCpiw8UVIIEnTZVqK3F8te
         q1iswqUrqr9IOsXRdBEYDzLiKBYM7igGcT/Gf0oBQLU4uXVtwTLphaYaCbhzYqvhPRmT
         ZNWT2hmgzZc6jzFfxeEptyc3D9kezFNB2VQybICtqq/J6wTVDr57NOBlXkqeWLiIdsvu
         O9h8aPleSOECIcLuDPmLLEJ5xcXEm1HMSclZsV1yhkUwC/tT55EIrwdHDHQPip7Zgn85
         R8sA==
X-Forwarded-Encrypted: i=1; AL+hErESalYKvJHtwjt4MQ+UZ1AhiSctUNFlUq3gD6PTEakeJnK9SyXynfiGIT7Xxv4u03b8nvDRz7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEodmp77lF6s7HbnfFfi5hwkMUHKsUpLMsUjUlreCYrLOFTau+z
	BPeEkpCNidlYGL56Vlr47Gfm0u2WdWsKOzvARBuAP5G1sHu8M7WOrl5L/s4EWuFdYnJbo2i1p9m
	OC4dLCAqsLQCtXca4IXexD/CTIVaRd52cnqND2U5bmw==
X-Gm-Gg: AZFdTZfDjgK8qzRRmdyarSIPNhR7K6cBFuoPUh2SjQGiyqwdvnqb3xe3jXKiolUmvfD
	CiHUo6+M47Pn08+B71cDml9Ot6tnoOML+KW6DxfbJg+G9cIk5fQe9UWMj80FATLYHgya5tYYNXZ
	ipCwhPco3vWwHc0HebWd52wE3PMD4RrJOJ0gPw4XxXQQCnHuSm0tTy/ZVYVttLZowcq0h3WW2hC
	SEOWq8No7kQ6+ZXiR/5fBjSbElI4rgm2VD2NFJlJwPIWwoHCTP1bcngyO28rp1ecxnp7j8oewYz
	pL7oJmoMEs8xMwDEHUf2gV45p1CDDc37ZH9lZgPbqopHoTAUTBxDMJsuI772oT5lpp0XBblTdtI
	BWxl0FoMoqEp6S+CxObkOPrp8Q1WojNseKTJY6IGw4q/8MHXo+EilezPBFZNA+tIBubzTsuhHvz
	WGHvM=
X-Received: by 2002:a05:622a:a884:b0:560:8195:65f with SMTP id
 d75a77b69052e-5608f4881cfmr188310241cf.64.1798115813586; Thu, 24 Dec 2026
 04:36:53 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?0JzQsNGA0Log0J/QtdGC0YPRhdC+0LI=?= <midimaxicraft@gmail.com>
Date: Thu, 24 Dec 2026 17:36:41 +0500
X-Gm-Features: Aa3M54rjm_bl-rcEr1TsatVpPOlnOXIelNxDDFwdKZzxxHyeK6OOYSvBW4RUT3g
Message-ID: <CAKRcyWBDs_CZpUUGNzCEuLv4GKQ+k-Bv0CLLuQYK-jMLb=0d4A@mail.gmail.com>
Subject: [BUG] wifi: rtw88: RTL8822CE initialization holds RTNL mutex for over
 one second
To: pkshih@realtek.com, linux-wireless@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I would like to report a performance issue involving prolonged global
RTNL mutex contention during RTL8822CE hardware initialization with
the rtw88 driver.

The issue was discovered while investigating a boot-time performance
regression after migrating from NetworkManager with the iwd backend to
standalone iwd.

## 1. Environment

Hardware:

- Laptop: MSI GE70 2QE
- CPU: Intel Core i7-4720HQ
- Architecture: x86_64
- Wireless adapter: Realtek RTL8822CE 802.11ac PCIe
- PCI device ID: 10ec:c822
- PCI subsystem ID: 10ec:c822
- PCI address: 0000:05:00.0
- Kernel driver: rtw88_8822ce
- Firmware version: 9.9.15

Software:

- Distribution: CachyOS (Arch Linux based)
- Kernel: 7.4.0-1-cachyos-bore-lto
- Kernel configuration: SMP PREEMPT_DYNAMIC
- Kernel taint: 4097 (P, O)
- iwd: 3.12-2.1
- OpenSSH: 10.6p2-1.1
- glibc: 2.44+r95+ga19add984c22-2
- systemd: 263-1
- linux-firmware-realtek: 1:20261124-1

The issue was initially investigated on kernel
7.3.9-1-cachyos-bore-lto and remained reproducible after updating to
7.4.0-1-cachyos-bore-lto.

Reproduction on an unmodified upstream kernel has not yet been
verified. I am reporting the observed RTNL contention rather than
claiming a regression between upstream kernel versions.

## 2. Problem description

After migrating from NetworkManager with the iwd backend to standalone
iwd, I noticed that sshd.service startup time increased from
approximately 20 ms to 1.0=E2=80=931.1 seconds.

Further investigation using strace and bpftrace revealed that OpenSSH
was blocked on the global rtnl_mutex while the rtw88 driver was
initializing the wireless adapter.

A systemd-udevd worker was also blocked on the same mutex.

The delay occurs before wireless association and DHCP completion.
OpenSSH is not waiting for network connectivity, DNS resolution, SSH
host key generation, or initial CRNG initialization.

The observed delay is caused by contention on rtnl_mutex during
wireless interface activation.

## 3. Expected behaviour

Wireless hardware initialization should avoid unnecessarily delaying
unrelated networking operations.

Where possible, lengthy hardware initialization operations should not
require holding a global networking mutex for their entire duration.

## 4. Actual behaviour

During wireless interface activation, the iwd process enters the
kernel through rtnetlink and holds rtnl_mutex for approximately one
second while executing the rtw88 hardware initialization path.

Other processes requiring RTNL remain blocked until hardware
initialization completes.

In the observed case, this significantly delays OpenSSH startup and
also blocks a udev worker.

## 5. Steps to reproduce

1. Use a system equipped with an RTL8822CE wireless adapter and the
rtw88 driver.
2. Configure standalone iwd to automatically connect to a saved
wireless network during boot.
3. Enable sshd.service with the default wildcard listen address configurati=
on.
4. Reboot.
5. Inspect sshd.service startup time using systemd-analyze blame.
6. If necessary, trace RTNL contention during wireless interface activation=
.

The initial iwd configuration was:

    [General]
    EnableNetworkConfiguration=3Dtrue
    AddressRandomization=3Ddisabled

    [Network]
    NameResolvingService=3Dsystemd

    [Scan]
    DisableRoamingScan=3Dtrue

    [DriverQuirks]
    PowerSaveDisable=3D*

The delay was consistently observed across multiple boots on my system.

## 6. Startup measurements

OpenSSH startup times:

NetworkManager with iwd backend:

    Boot 1: 27.405 ms
    Boot 2: 19.022 ms
    Boot 3: 18.945 ms

Standalone iwd:

    Boot 1: 1117.308 ms
    Boot 2: 1050.752 ms

Restarting OpenSSH after boot:

    Approximately 15=E2=80=9319 ms

With the DefaultInterface quirk enabled:

    Approximately 1023 ms

With explicit IPv4 and IPv6 listen addresses:

    36 ms

The change in network management configuration appears to expose RTNL
contention by changing the relative timing of wireless interface
initialization and OpenSSH startup.

I have not performed equivalent RTNL ownership tracing under the
previous NetworkManager configuration.

## 7. System call tracing

A strace capture of OpenSSH during boot identified the following slow
system call:

    socket(AF_NETLINK, SOCK_RAW|SOCK_CLOEXEC,
           NETLINK_ROUTE) =3D 6

    sendto(6, ..., 20, 0,
           {sa_family=3DAF_NETLINK, nl_pid=3D0,
            nl_groups=3D00000000}, 12)
           =3D 20 <0.949301>

The NETLINK_ROUTE sendto() call took 949.301 ms.

Subsequent recvmsg() calls and IPv4/IPv6 socket binding completed
without comparable delays.

This localized the startup delay to the Netlink request rather than
TCP socket creation or binding.

## 8. Lock contention tracing

Using the lock:contention_begin and lock:contention_end tracepoints, I
obtained the following measurements:

    LOCK WAIT comm=3D(udev-worker) pid=3D542
    duration_ns=3D999785351 ret=3D0

    LOCK WAIT comm=3Dsshd pid=3D830
    duration_ns=3D999796742 ret=3D0

    SSHD NETLINK duration_ns=3D1018030896

Both processes were waiting on the same mutex address:

    0xffffffff964191b8

The address was verified against /proc/kallsyms during the same boot:

    ffffffff964191b8 b rtnl_mutex

The OpenSSH kernel stack while blocked was:

    __schedule
    schedule
    schedule_preempt_disabled
    __mutex_lock
    rtnl_dumpit
    netlink_dump
    __netlink_dump_start
    rtnetlink_rcv_msg
    netlink_rcv_skb
    netlink_unicast
    netlink_sendmsg
    __sys_sendto
    __x64_sys_sendto
    do_syscall_64
    entry_SYSCALL_64_after_hwframe

The udev worker was blocked through:

    __mutex_lock
    dev_ethtool
    dev_ioctl
    sock_do_ioctl
    sock_ioctl
    __x64_sys_ioctl
    do_syscall_64
    entry_SYSCALL_64_after_hwframe

## 9. RTNL ownership tracing

A subsequent targeted bpftrace capture traced mutex_lock() and
mutex_unlock(), filtered by the address of rtnl_mutex, together with
selected rtw88 and mac80211 functions.

The following events were recorded:

    RTNL ACQUIRED comm=3Diwd tid=3D799
    timestamp_ns=3D7917487206

    DRIVER ENTER kprobe:ieee80211_open
    timestamp_ns=3D7917496904

    DRIVER ENTER kprobe:rtw_ops_start
    timestamp_ns=3D7917503638

    DRIVER ENTER kprobe:rtw_core_start
    timestamp_ns=3D7917506133

    DRIVER ENTER kprobe:rtw_power_on
    timestamp_ns=3D7917509456

    DRIVER RETURN kretprobe:rtw_power_on
    timestamp_ns=3D8942692229

    DRIVER RETURN kretprobe:rtw_core_start
    timestamp_ns=3D8942705893

    DRIVER RETURN kretprobe:rtw_ops_start
    timestamp_ns=3D8942707616

    DRIVER RETURN kretprobe:ieee80211_open
    timestamp_ns=3D8944281947

    RTNL RELEASED comm=3Diwd tid=3D799
    duration_ns=3D1026852319
    timestamp_ns=3D8944339353

    RTNL ACQUIRED comm=3D(udev-worker) tid=3D532
    timestamp_ns=3D8944373600

    RTNL ACQUIRED comm=3Dsshd tid=3D826
    timestamp_ns=3D8944393888

The measured RTNL hold time was 1026.852 ms.

Approximately 1025.183 ms, or 99.84% of the measured hold time, was
spent inside rtw_power_on().

OpenSSH acquired RTNL approximately 54.5 microseconds after iwd released it=
.

Measured function durations:

    ieee80211_open():       1026.785 ms
    ieee80211_do_open():    1026.779 ms
    rtw_ops_start():        1025.204 ms
    rtw_core_start():       1025.200 ms
    rtw_power_on():         1025.183 ms
    rtw_mac_power_on():        0.976 ms
    rtw_mac_power_switch():    0.902 ms
    rtw_pci_start():           0.011 ms

These durations are inclusive and should not be added together.

## 10. Hardware initialization call stacks

The interface activation path observed while RTNL was held was:

    rtnl_setlink
    do_setlink
    netif_change_flags
    __dev_change_flags
    __dev_open
    ieee80211_open
    ieee80211_do_open
    drv_start
    rtw_ops_start
    rtw_core_start
    rtw_power_on
    rtw8822c_phy_set_param

Multiple blocking events were observed during PHY configuration.

Representative stack:

    __schedule
    schedule
    schedule_timeout
    msleep
    rtw_parse_tbl_phy_cond
    rtw_phy_load_tables
    rtw8822c_phy_set_param
    rtw_power_on
    rtw_core_start
    rtw_ops_start
    drv_start
    ieee80211_do_open
    ieee80211_open
    __dev_open
    __dev_change_flags
    netif_change_flags
    do_setlink
    rtnl_setlink

Additional blocking events were observed through:

    schedule_hrtimeout_range_clock
    usleep_range_state
    rtw_parse_tbl_phy_cond
    rtw_phy_load_tables
    rtw8822c_phy_set_param
    rtw_power_on

and:

    schedule_hrtimeout_range_clock
    usleep_range_state
    rtw_read8_physical_efuse
    rtw8822c_phy_set_param
    rtw_power_on

The trace also contained an approximately 817 ms interval between the
last observed blocking event in rtw_parse_tbl_phy_cond() and the first
observed blocking event in rtw_read8_physical_efuse().

The current tracing data does not establish which operations account
for that entire interval. Therefore, I cannot attribute the full
initialization delay exclusively to msleep() or usleep_range().

## 11. Additional tests

I tested the following iwd driver quirk:

    [DriverQuirks]
    DefaultInterface=3Drtw*
    PowerSaveDisable=3D*

The iwd journal confirmed that the configuration was applied:

    Driver Flags: DefaultInterface PowerSaveDisable
    Wiphy phy0 will only use the default interface

However, the OpenSSH startup delay remained approximately 1023 ms.

This indicates that avoiding wireless interface recreation is
insufficient to eliminate the observed delay.

## 12. Workaround

Explicitly configuring both wildcard listen addresses in OpenSSH:

    ListenAddress 0.0.0.0
    ListenAddress ::

reduced sshd.service startup time from 1023 ms to 36 ms.

Both IPv4 and IPv6 listeners remained functional.

The total userspace boot time decreased from 3.985 seconds to 3.368
seconds, and OpenSSH was no longer on the systemd critical path.

This workaround addresses the observed OpenSSH startup delay without
modifying the kernel or systemd service dependencies.

However, it does not address the underlying RTNL contention during
wireless hardware initialization.

## 13. Questions

Is the approximately one-second execution time of rtw_power_on()
expected for RTL8822CE hardware?

Are there known opportunities to optimize the PHY initialization path
without violating hardware timing requirements?

Is it possible to reduce the duration for which the global RTNL mutex
is held during this hardware initialization?

Could this interface activation path benefit from the ongoing work to
reduce RTNL usage in the networking and wireless subsystems?

I understand that some delays may be required by the hardware. I am
not suggesting that these delays should be removed without validation.

My primary concern is that unrelated networking operations are blocked
for approximately one second while hardware initialization is
performed under the global RTNL mutex.

I can provide the complete strace and bpftrace captures, tracing
scripts, additional system information, and perform further testing if
needed.

I would also be willing to test proposed patches on this hardware.

Thank you for your time and for maintaining the driver.

Best regards,
Mark
