Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603794;
	b=31GPtFnhFGUS4/h8NCAAh+QuGGvMDs1Y+ASYOv2FQmHFvezqYSU4G8XeiKXklN34UeZM
	 RC+ASNbPAyK5z8dIAt2h4EDvHRDVPwC1YCHujHPyI7UI8rh3mkn2OCYq4qj+BXbEIaQw9
	 D1GJlW608gGDQwG5pN6K7zZO+jgcjRmta3piNFCgDPt89kg++LfiX0bB4G8qf31guzB4c
	 xO8fWyaZ7B1E+6RuGLjddePH35mrzSnUa2bCGYJM6rztBMQ9CMOKov8/Fu0xnOJrbymDP
	 houfh7iFqiFf1nHJXhbpdiyvyyj/7XmSRqAZLS2wMej0P3hsEHFuEmU/gUBdvczmj6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RCtojXC/XFxhmTMZlrEtZQNKEonmdB9v3HxnTd1cIos=;
	b=XyOz+0+y/eganG26/hcZSyqHKnpyYuidZy1sq8kLUde/D18vlEnBbt1KGk3NwR+RkO3i
	 advinhn9KwfzM9DxbLn1tCXGrg9qLlMUMPytBUDvC2uOvghInLC/oC3zLGSoqwQqQdrB8
	 2oUIMIhACYmg9VD6BUHsFR5uYkPhRv9aiCxXiPw4oj+xZd88+7Ih66oc2EO+DNaf64bRF
	 j4LThE/eIUNpsdsMycUZ2XYdM7f/NGvLSWonv0X4Lv4lGTHk+AZ/0vlMcrSU1kOL/lFmE
	 ev3U4Vnkt5M3x3Sn/0+bS3JPfTs/vZGconbgFMoHpeK2LY5mdEvLYHVXBmafbi0hG9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJACAeyd;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E3C606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E3C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJACAeyd
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so12094025e9.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603793; x=1798208593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCtojXC/XFxhmTMZlrEtZQNKEonmdB9v3HxnTd1cIos=;
        b=sJACAeyd/kLzwNb6DYXP+noAkUbiNeDta2tLYjWPeErVivrX0YcDA8MantBnLXHT0U
         ma9XVqSDz+Ckpvr4S9oWXdTSfTsf/V5ipUT6D27VXX2FMahclJV6tRXLqoLwwA9GJjIK
         CU2BW76X7YUXzjIR5M58LEL+mnjN4YelvZg18b8lKruXfWcc+byYrVw2TkyOFKeBegMd
         H6R6Daf1/xeyzkDRs6PaXyJ29IX/820g6UwEw5tgaUnP+9TsbsflBirCpQgjMkCl7X1g
         SZJAR0dkbuP9QdzlWRkWRrEo0WG19Pn++M2XB6VIaHMFm18kAo2gg+dDQ7MFzVX5Fj2R
         1h+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603793; x=1798208593;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCtojXC/XFxhmTMZlrEtZQNKEonmdB9v3HxnTd1cIos=;
        b=CnL7VZJ9RkyY6Awiy8bB9MazGgOlOl7tc0Y6hSomC9lIS52htZPMipHBa8eJgd294u
         B6YtbZUcLgHKmnsHmAZkDMxFy7JprbEgXHQ1vYdIGLRiD97kQEZzmbo9qtTFEVQ7+pwr
         m1CcYVxAoz1pFMdG5J3D5ebvfg1mdPA1K2KDsCeAmkSaxEwpFWqSrAW9xnDVbc/+NWUp
         t3J/MIbAaG6upau641AO81uzJaxr0qAsg7J9qh0yNQ8e54EA2ao+WEkR9BA+i52CzFme
         O3fXN+ctg/zWfqx37Jh6ARjEQ4VtrI/dr+JaJUpshCLZ4kyzx/JVuKApfJ0LbKI/AJw4
         Dwxg==
X-Forwarded-Encrypted: i=1; AL+hErHcli5kc6HcSKWOczfXVvtZFis7hRfM+Wn3xbXwmTJ+djS+T/VJfIy0SAo8NuPM/VZexisgxKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uECsMm7TYTFJnyAw7J9S1wFxUnLWMPB4F/rl3Q7TjqWbU8y6JiP
	38uG42WIr0ftFnRuxfX4frXc7tx0Wz7Vh2EWo1bKBKyKyKH2AmAwl2k3
X-Gm-Gg: AZFdTZdR4C6SlvHTxaTR9xxfVPftWPToKrgoA46uuhumHuTTrHPUmikTTfCZP/uqFVi
	A+51+MgaFRETZoez2PYGEc+39eMLi+thFO2uVDttLqSiJlfCwTl2X66wqJTrEnIkO/1/MaRul8S
	aCriyAPQ3fNddWF62XGFzwHtG+Uma+tgbiNNaEJvkRm0QCvhqtZQ3HSOzYORTMJprPcC6ahMlUB
	Ej8N5TGWh6AaCG1IhVS88nsED0U9gJCUE1hU4BLn54VfSrdMiq6RR1QObZ5o4bjUy6T/RxFYuZJ
	4iCgxGW3MtT2OnzPOkVdfFtsR7pcKjk+3USjgiruhBEUfdurNEpDH61xLEumVk6oViE0KNqdgOw
	RBb36/KbJmw5Cwr19zgOkgkY9UglGig+tNA67aTN4SvMkeJUSqrLarb7CHpOu5I9/RxGkVPbLyE
	gIvEdNXM1/afgEd4X9/s46vFfNUM0mvqAC5VQSFpGHB+L1+Mqp7Auf4jk/xoM6lSOCoQahhjm4C
	MbCFcQEoc6u54bCSAQZWPuGKyZmKlVFhg0lTktcR8/3Ok6j/V2RCooeBGcbzWMUpSYlW2SggdXQ
	uxYuy5uzpQWTj0P4nnK1EAdEcOAlmviLUKRNQRw/KoISi3DnikKoQBLIT4GXSgPOA0eFPSFgd0v
	EfQINCahMWtc=
X-Received: by 2002:a05:600c:3f0b:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd9e0efa5amr82166655e9.10.1797603792617;
        Fri, 18 Dec 2026 06:23:12 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm21396309f8f.36.2026.12.18.06.23.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:23:12 -0800 (PST)
Date: Fri, 18 Dec 2026 14:23:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: kernel test robot <yi1.lai@intel.com>, oe-lkp@lists.linux.dev,
 lkp@intel.com, Harry Yoo <harry@kernel.org>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, jmaloy@redhat.com, tung.quang.nguyen@est.tech,
 netdev@vger.kernel.org
Subject: Re: [linux-next:master] [mm, slab] 191d6b1051:
 BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create
Message-ID: <20261218142310.25232d13@pumpkin>
In-Reply-To: <b2074084-45d1-470f-97c3-57782004988a@kernel.org>
References: <20261218025554.18de83d6-lkp@intel.com>
	<b2074084-45d1-470f-97c3-57782004988a@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 11:16:41 +0100
"Vlastimil Babka (SUSE)" <vbabka@kernel.org> wrote:

> On 12/18/26 03:21, kernel test robot wrote:
> > 
> > 
> > Hello,
> > 
> > kernel test robot noticed "BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create" on:
> > 
> > commit: 191d6b10514ac985fbb24fd62f588c091c58e121 ("mm, slab: deprecate CONFIG_SLUB_TINY and reduce its Kconfig effects") https://git.kernel.org/cgit/linux/kernel/git/next/linux-next.git master  
> 
> That commit unblocks CONFIG_KASAN when CONFIG_SLUB_TINY is enabled so that's
> why it's flagged, there can be no KASAN report before it. But I doubt the
> error below is also caused by CONFIG_SLUB_TINY and not something in tipc itself.

It doesn't make sense either.
Something is awry.

Line 247 in the sources I have is inside __compiletime_strlen() within
sized_strcpy() and probably for the strscpy(l->name, tipc_bclink_name).

But tipc_bclink_name is extern char[], the actual definition is [15] so
+1f/40 makes no sense at all.
Not only that, but __compiletime_strlen() isn't supposed to generate
any code.

The only way it can make sense is if:
- __builtin_object_size(tipc_bclink_name) returned 0x20 (instead of unknown).
- The compiler incorrectly generated code for __builtin_constant_p(tipc_bclink_name[31]).
- KASAN decided that that address was unwritten - does it add guards to every
  global char []?.
- The size of the item guessed from the symbol table is wrong.  

It has to be said that tipc_bclink_name ought to be a #define.
But that isn't really relevant to what has happened here.

It might be necessary to see what the compiler did by looking at the object
file net/tipc/link.o.
Although KASAN makes the files pretty unreadable.

David

> 
> > 
> > [test failed on linux-next/master 7689e5ba871e9f586cf016f475187f3a31f645bd]
> > 
> > in testcase: boot
> > 
> > config: x86_64-randconfig-2000-20261215
> > compiler: clang-23
> > test machine: qemu-system-x86_64 -enable-kvm -cpu Cascadelake-Server-noTSX,enforce -smp 4 -m 16G
> > 
> > (please refer to attached dmesg/kmsg for entire log/backtrace)
> > 
> > 
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
> > | Reported-by: kernel test robot <yi1.lai@intel.com>
> > | Closes: https://lore.kernel.org/oe-lkp/20261218025554.18de83d6-lkp@intel.com
> > 
> > 
> > [   17.549238][    T1] BUG: KASAN: global-out-of-bounds in tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> > [   17.549238][    T1] Read of size 1 at addr ffffffff86c01d9f by task swapper/0/1
> > [   17.549238][    T1]
> > [   17.549238][    T1] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G                T   7.4.0-rc1-00010-g191d6b10514a #1 PREEMPT
> > [   17.549238][    T1] Tainted: [T]=RANDSTRUCT
> > [   17.549238][    T1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> > [   17.549238][    T1] Call Trace:
> > [   17.549238][    T1]  <TASK>
> > [   17.549238][    T1]  __dump_stack (dump_stack.c:94)
> > [   17.549238][    T1]  dump_stack_lvl (dump_stack.c:120)
> > [   17.549238][    T1]  print_address_description (kasan/report.c:378)
> > [   17.549238][    T1]  print_report (kasan/report.c:482)
> > [   17.549238][    T1]  kasan_report (kasan/report.c:595)
> > [   17.549238][    T1]  ? tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> > [   17.549238][    T1]  __asan_report_load1_noabort (kasan/report_generic.c:378)
> > [   17.549238][    T1]  tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> > [   17.549238][    T1]  tipc_bcast_init (tipc/bcast.c:707)
> > [   17.549238][    T1]  tipc_init_net (tipc/core.c:85)
> > [   17.549238][    T1]  ops_init (core/net_namespace.c:137)
> > [   17.549238][    T1]  register_pernet_operations (core/net_namespace.c:1363)
> > [   17.549238][    T1]  register_pernet_device (core/net_namespace.c:1489)
> > [   17.549238][    T1]  tipc_init (tipc/core.c:160)
> > [   17.549238][    T1]  __initstub__kmod_tipc__1365_229_tipc_init6 (tipc/core.c:229)
> > [   17.549238][    T1]  do_one_initcall (main.c:1419)
> > [   17.549238][    T1]  ? rds_tcp_init_net (tcp.c:?)
> > [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> > [   17.549238][    T1]  ? __this_cpu_preempt_check (smp_processor_id.c:64)
> > [   17.549238][    T1]  ? lockdep_hardirqs_on (locking/lockdep.c:4516)
> > [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> > [   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
> > [   17.549238][    T1]  ? trace_hardirqs_on (trace/trace_preemptirq.c:79)
> > [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> > [   17.549238][    T1]  ? trace_hardirqs_off_finish (trace/events/preemptirq.h:36 (discriminator 3))
> > [   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
> > [   17.549238][    T1]  ? do_initcall_level (linux/srcutree.h:332 (discriminator 4))
> > [   17.549238][    T1]  ? next_arg (cmdline.c:294)
> > [   17.549238][    T1]  ? parameq (linux/fortify-string.h:218 params.c:99)
> > [   17.549238][    T1]  ? parse_args (params.c:153)
> > [   17.549238][    T1]  ? kasan_save_alloc_info (kasan/generic.c:570)
> > [   17.549238][    T1]  do_initcall_level (main.c:1481 (discriminator 1))
> > [   17.549238][    T1]  do_initcalls (main.c:1497)
> > [   17.549238][    T1]  do_basic_setup (main.c:1517)
> > [   17.549238][    T1]  kernel_init_freeable (main.c:1732)
> > [   17.549238][    T1]  ? rest_init (main.c:?)
> > [   17.549238][    T1]  kernel_init (main.c:1622)
> > [   17.549238][    T1]  ret_from_fork (x86/kernel/process.c:158)
> > [   17.549238][    T1]  ? rest_init (main.c:?)
> > [   17.549238][    T1]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> > [   17.549238][    T1]  </TASK>
> > [   17.549238][    T1]
> > [   17.549238][    T1] The buggy address belongs to the variable:
> > [   17.549238][    T1]  tipc_bclink_name+0x1f/0x40
> > [   17.549238][    T1]
> > [   17.549238][    T1] The buggy address belongs to the physical page:
> > [   17.549238][    T1] page: refcount:1 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x6c01
> > [   17.549238][    T1] flags: 0x4000000000002000(reserved|zone=1)
> > [   17.549238][    T1] raw: 4000000000002000 ffffea00001b0048 ffffea00001b0048 0000000000000000
> > [   17.549238][    T1] raw: 0000000000000000 0000000000000000 00000001ffffffff 0000000000000000
> > [   17.549238][    T1] page dumped because: kasan: bad access detected
> > [   17.549238][    T1]
> > [   17.549238][    T1] Memory state around the buggy address:
> > [   17.549238][    T1]  ffffffff86c01c80: 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 00 00 00 00
> > [   17.549238][    T1]  ffffffff86c01d00: 00 00 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 f9 f9
> > [   17.549238][    T1] >ffffffff86c01d80: 00 07 f9 f9 00 00 00 00 00 00 00 f9 f9 f9 f9 f9
> > [   17.549238][    T1]                             ^
> > [   17.549238][    T1]  ffffffff86c01e00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 f9
> > [   17.549238][    T1]  ffffffff86c01e80: f9 f9 f9 f9 00 00 00 00 00 00 01 f9 f9 f9 f9 f9
> > [   17.549238][    T1] ==================================================================
> > [   17.904091][    T1] Disabling lock debugging due to kernel taint
> > [   17.908480][    T1] NET: Registered PF_TIPC protocol family
> > [   17.912932][    T1] tipc: Started in single node mode
> > [   17.916802][    T1] 9pnet: Installing 9P2000 support
> > [   17.923003][    T1] NET: Registered PF_IEEE802154 protocol family
> > [   17.927872][    T1] Key type dns_resolver registered
> > [   17.931604][    T1] Key type ceph registered
> > [   17.935106][    T1] libceph: loaded (mon/osd proto 15/24)
> > [   17.939876][    T1] batman_adv: B.A.T.M.A.N. advanced 7.4.0-rc1-00010-g191d6b10514a (compatibility version 15) loaded
> > [   17.947813][    T1] openvswitch: Open vSwitch switching datapath
> > [   17.953091][    T1] NET: Registered PF_VSOCK protocol family
> > [   17.957437][    T1] mpls_gso: MPLS GSO support
> > [   17.962939][    T1] microcode: Current revision: 0x00000001
> > [   17.967293][    T1] resctrl: No MBM correction factor available
> > [   17.971838][    T1] ... APIC ID:      00000000 (0)
> > [   17.972627][    T1] ... APIC VERSION: 00050014
> > [   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000000000
> > [   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000001000
> > [   17.972627][    T1]
> > [   17.996700][    T1] number of MP IRQ sources: 15.
> > [   18.000160][    T1] number of IO-APIC #0 registers: 24.
> > [   18.003518][    T1] testing the IO APIC.......................
> > [   18.007856][    T1] IO APIC #0......
> > [   18.010421][    T1] .... register #00: 00000000
> > [   18.013753][    T1] .......    : physical APIC id: 00
> > [   18.017426][    T1] .......    : Delivery Type: 0
> > [   18.020869][    T1] .......    : LTS          : 0
> > [   18.024227][    T1] .... register #01: 00170011
> > [   18.027169][    T1] .......     : max redirection entries: 17
> > [   18.031301][    T1] .......     : PRQ implemented: 0
> > [   18.034624][    T1] .......     : IO APIC version: 11
> > [   18.038697][    T1] .... register #02: 00000000
> > [   18.041686][    T1] .......     : arbitration: 00
> > 
> > 
> > The kernel config and materials to reproduce are available at:
> > https://download.01.org/0day-ci/archive/20261218/20261218025554.18de83d6-lkp@intel.com
> > 
> > 
> > --
> > 0-DAY CI Kernel Test Service
> > https://github.com/intel/lkp-tests/wiki
> >   
> 

